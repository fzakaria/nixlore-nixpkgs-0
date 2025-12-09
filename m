From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Tue, 09 Dec 2025 10:54:25 +0000
Message-ID: <469112.rc2602125410@nixpkgs.nixlore.dev>
In-Reply-To: <469112.rc2600765189@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev> <469112.rc2600765189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#discussion_r2602125410
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/sensor/hddtemp.nix b/nixos/modules/hardware/sensor/hddtemp.nix
> @@ -14,11 +14,11 @@ let
> [...]
> -    drives=""
> -    for i in $raw_drives; do
> -      drives+=" $(realpath $i)"
> +    declare -a raw_drives
> +    raw_drives=( ${lib.concatStringsSep " " (map (drives: "\"${drives}\"") cfg.drives)} )
> +    declare -a drives
> +    for i in "''${raw_drives[@]}"; do
> +      drives+=( "$(realpath "$i")" )

Done the other two.

Re the question, there were two separate shellcheck issues in the script:
` " $(realpath $i)"`  - unquoted `$i` may result in parameter expansion
`$drives` - final substitution was impossible to do safely because it was building a list of arguments as a string.

Fix - correctly quote parameters to `realpath` (and it's return value), and use bash arrays to gather a list of drives and then correctly quote it on the final expansion.
