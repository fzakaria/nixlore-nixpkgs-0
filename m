From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Tue, 22 Sep 2026 18:13:10 +0000
Message-ID: <469112.rc4074876758@nixpkgs.nixlore.dev>
In-Reply-To: <469112.rc2600765189@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev> <469112.rc2600765189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#discussion_r4074876758
X-GitHub-Login: jadewilk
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

this was intentional https://github.com/NixOS/nixpkgs/commit/916b3f3bbea4efa5acdbfdc605d62b9eb4dfb2b5

i dont know what to suggest other than a revert of this change and adding a shellcheck ignore..
