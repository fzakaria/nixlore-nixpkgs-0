From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Sun, 23 Aug 2026 22:10:49 +0000
Message-ID: <469112.rc3839730348@nixpkgs.nixlore.dev>
In-Reply-To: <469112.patch.9682bf1836aa@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev> <469112.patch.9682bf1836aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#discussion_r3839730348
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/sensor/hddtemp.nix b/nixos/modules/hardware/sensor/hddtemp.nix
> @@ -14,11 +14,11 @@ let
> [...]
>  
> -    raw_drives=""
> -    ${lib.concatStringsSep "\n" (map (drives: "raw_drives+=\"${drives} \"") cfg.drives)}
> -    drives=""
> -    for i in $raw_drives; do
> -      drives+=" $(realpath $i)"
> +    declare -a raw_drives
> +    raw_drives=( ${lib.concatStringsSep " " (map (drive: "\"${drive}\"") cfg.drives)} )

Would this work instead?

```suggestion
    raw_drives=( ${lib.escapeShellArgs cfg.drives)} )
```
