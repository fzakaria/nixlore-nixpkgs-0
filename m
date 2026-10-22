From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: add darwin support
Date: Thu, 22 Oct 2026 07:24:22 +0000
Message-ID: <577194.rc4345600295@nixpkgs.nixlore.dev>
In-Reply-To: <577194@nixpkgs.nixlore.dev>
References: <577194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577194#discussion_r4345600295
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
> @@ -50,14 +50,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace buildit.bash \
> +      --replace-fail 'OS="linux"' 'OS="darwin"' \
> +      --replace-fail 'FPCKOPT=" -B' 'FPCKOPT=" -dLCL -dLCL$WIDGET -B' \
> +      --replace-fail '-Fi$LAZ_DIR/components/printers/unix ' \
> +        '-Fi$LAZ_DIR/components/printers/unix -Fi$LAZ_DIR/components/printers/qt '
> +  '';

this fixes a linux-oriented build script
