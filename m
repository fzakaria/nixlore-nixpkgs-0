From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_pihole-ftl-setup:_lists_fail_to_add_=E2=80=94_type_sent_in_?= =?utf-8?q?JSON_body_instead_of_query_parameter?=
Date: Mon, 13 Apr 2026 22:29:05 +0000
Message-ID: <500852.c4240028590@nixpkgs.nixlore.dev>
In-Reply-To: <500852@nixpkgs.nixlore.dev>
References: <500852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500852#issuecomment-4240028590
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohh, not yet. I thought it was the update that would solve it. 

I think i found a more robust way to load the lists however. Essentially, you edit the gravity.db sqlite database directly, bypassing the API. This is what's in my current code


```nix
{
    config,
    inputs,
    pkgs,
    ...
}:
let
    db = "${config.services.pihole-ftl.stateDirectory}/gravity.db";
    lists = [
        {
            url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
            comment = "default blocklist";
        }
        {
            url = "https://raw.githubusercontent.com/hagezi/dns-blocklists/main/adblock/pro.txt";
            comment = "hagezi blocklist";
        }
        {
            url = "https://raw.githubusercontent.com/PolishFiltersTeam/KADhosts/master/KADhosts.txt";
            comment = "KADhosts";
        }
        {
            url = "https://raw.githubusercontent.com/FadeMind/hosts.extras/master/add.Spam/hosts";
            comment = "FadeMind spam";
        }
        {
            url = "https://v.firebog.net/hosts/static/w3kbl.txt";
            comment = "Firebog suspicious";
        }
    ];

    addListsScript = pkgs.writeShellScript "pihole-add-lists" ''
        set -euo pipefail

        ${pkgs.lib.concatMapStrings (list: ''
            echo "Adding list: ${list.url}"
            ${pkgs.sqlite}/bin/sqlite3 "${db}" \
              "INSERT OR IGNORE INTO adlist (address, enabled, comment) \
               VALUES ('${list.url}', 1, '${list.comment}');"
        '') lists}

        echo "Updating gravity..."
        ${pkgs.pihole}/bin/pihole updateGravity
    '';
in
{

    systemd.services.pihole-add-lists = {
        description = "Add Pi-hole blocklists via API";
        after = [ "pihole-ftl.service" ];
        wantedBy = [ "pihole-ftl.service" ];
        serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
            ExecStart = addListsScript;
            User = "pihole";
        };
    };

   ...rest of config...
```

All you'd need to do is update the script to use the existing format, converting allow/block to 0 or 1 then inserting into the db
