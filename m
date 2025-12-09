From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Tue, 09 Dec 2025 01:51:45 +0000
Message-ID: <469112.rc2600765189@nixpkgs.nixlore.dev>
In-Reply-To: <469112.patch.9682bf1836aa@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev> <469112.patch.9682bf1836aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#discussion_r2600765189
X-GitHub-Login: Prince213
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

Why doesn't this trigger shellcheck?
