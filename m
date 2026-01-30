From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: 0.30.4-1 -> 0.30.5
Date: Fri, 30 Jan 2026 23:50:41 +0000
Message-ID: <482630.rc2748455271@nixpkgs.nixlore.dev>
In-Reply-To: <482630.patch.85a935c358b1@nixpkgs.nixlore.dev>
References: <482630@nixpkgs.nixlore.dev> <482630.patch.85a935c358b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482630#discussion_r2748455271
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/klayout/default.nix b/pkgs/applications/misc/klayout/default.nix
> @@ -48,17 +50,29 @@ mkDerivation rec {
> [...]
> +            install -Dm444 etc/logo.png $out/share/icons/hicolor/256x256/apps/klayout.png
>  
> -      install -Dm444 etc/klayout.desktop -t $out/share/applications
> -      install -Dm444 etc/logo.png $out/share/icons/hicolor/256x256/apps/klayout.png
> -      mv $out/lib/klayout $out/bin/
> +      # The build script puts the binary in the prefix ($out/lib).
> +            # We move/copy it to $out/bin to make it available in the user's PATH.
> +            cp $out/lib/klayout $out/bin/

Can you try `installBin` instead?
