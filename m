From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pihole-ftl: fix setup script to add allow and block lists
Date: Tue, 14 Apr 2026 10:50:02 +0000
Message-ID: <501100.c4243296277@nixpkgs.nixlore.dev>
In-Reply-To: <501100@nixpkgs.nixlore.dev>
References: <501100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501100#issuecomment-4243296277
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we look into writing to the DB directly and bypassing the API? Should be a more robust solution. I had claude write up this code but its untested. An earlier version of this code on the original issue works.


```nix
{
  cfg,
  config,
  lib,
  pkgs,
}:
let
  pihole = cfg.piholePackage;
  sqlite = lib.getExe' pkgs.sqlite "sqlite3";
  macvendorURL = lib.strings.escapeShellArg cfg.macvendorURL;
  gravityDb = lib.strings.escapeShellArg cfg.settings.files.gravity;
  macvendorFile = lib.strings.escapeShellArg cfg.settings.files.macvendor;
  typeToInt = type: if type == "block" then "0" else "1";
  insertStatements = lib.concatMapStrings (list:
    let
      url = lib.strings.escapeShellArg list.url;
      desc = lib.strings.escapeShellArg list.description;
    in ''
      echo "Adding list: ${list.url}"
      if ! ${sqlite} ${gravityDb} \
        "INSERT OR IGNORE INTO adlist (address, type, enabled, comment) \
         VALUES (${url}, ${typeToInt list.type}, ${if list.enabled then "1" else "0"}, ${desc});"; then
        echo "Failed to insert list: ${list.url}" >&2
        any_failed=1
      fi
    '') cfg.lists;
in
''
  set -uo pipefail
  pihole="${lib.getExe pihole}"

  if ! ${lib.getExe pkgs.curl} --retry 3 --retry-delay 5 ${macvendorURL} -o ${macvendorFile}; then
    echo "Failed to download MAC database from ${macvendorURL}" >&2
  fi

  any_failed=0

  if [ ! -f ${gravityDb} ]; then
    $pihole -g
    systemctl stop ${config.systemd.services.pihole-ftl.name}
  fi

  until ${sqlite} ${gravityDb} "SELECT count(*) FROM adlist;" > /dev/null 2>&1; do
    echo "Waiting for gravity.db to be ready..."
    ${lib.getExe' pkgs.coreutils "sleep"} 2
  done

  systemctl stop ${config.systemd.services.pihole-ftl.name}

  ${insertStatements}

  systemctl start ${config.systemd.services.pihole-ftl.name}

  if ! $pihole -g; then
    echo "pihole -g failed" >&2
    any_failed=1
  fi

  exit $any_failed
''

```
