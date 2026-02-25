From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr-xilinx: init at 0.8.2-unstable-2026-02-25
Date: Wed, 25 Feb 2026 22:55:35 +0000
Message-ID: <494173.rc2855915823@nixpkgs.nixlore.dev>
In-Reply-To: <494173.patch.982fdfe48eb5@nixpkgs.nixlore.dev>
References: <494173@nixpkgs.nixlore.dev> <494173.patch.982fdfe48eb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494173#discussion_r2855915823
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr-xilinx/package.nix b/pkgs/by-name/ne/nextpnr-xilinx/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    cp -r ../xilinx/python $out/share/nextpnr/
> +    cp ../xilinx/constids.inc $out/share/nextpnr/
> +
> +    runHook postInstall
> +  '';
> +
> +  strictDeps = true;
> +

Add
passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
