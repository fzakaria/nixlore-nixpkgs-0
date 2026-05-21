From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/vm: fix unpopulated `debsGrouped` after structuredAttrs refactor
Date: Thu, 21 May 2026 04:51:55 +0000
Message-ID: <522322.c4504916135@nixpkgs.nixlore.dev>
In-Reply-To: <522322@nixpkgs.nixlore.dev>
References: <522322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522322#issuecomment-4504916135
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

applied both suggestions, actually got your `debsGrouped` suggestion to look a bit nicer.

nix can specify `debsGrouped = [ "${drv1} ${drv2}" "${drv3}" ]` and _thanks to structuredAttrs_ bash gets that same array, and actually works exactly how we would want:
```sh
for component in "''${debsGrouped[@]}"; do  #< `component` is a string encoding of a group, with spaces preserved.
  echo
  echo ">>> INSTALLING COMPONENT: $component"
  debs=
  for i in $component; do  #< splits on space, to iterate each deb within the group
    debs="$debs /inst/$i";
  done
  ...
```
