From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Wed, 10 Dec 2025 04:45:32 +0000
Message-ID: <465963.rc2605173527@nixpkgs.nixlore.dev>
In-Reply-To: <465963.patch.37c2fd709729@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev> <465963.patch.37c2fd709729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#discussion_r2605173527
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit-zfs/package.nix b/pkgs/by-name/co/cockpit-zfs/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +    if [ -d system_files ]; then
> +      cp -r system_files/* $out/
> +    fi
> +
> +    for script in $out/etc/zfs/zed.d/*; do
> +      if [ -f "$script" ]; then
> +        wrapProgram "$script" \
> +          --set PATH "${coreutils}/bin:${bash}/bin:${python}/bin:${jq}/bin"

Use `makeBinPath`
