From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Sun, 16 Aug 2026 12:33:00 +0000
Message-ID: <539937.rc3791750104@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3734807795@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3734807795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3791750104
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
> @@ -79,13 +82,61 @@ stdenv.mkDerivation {
> [...]
> +
>    installPhase = ''
>      runHook preInstall
>  
> -    ./bootstrap.sh \
> -      --with-xmlada=${xmlada.src} \
> -      --with-kb=${gprConfigKbSrc} \
> -      --prefix=$out

+1 for keeping a separate call to the bootstrap script, instead of inlining it's contents. Will especially help if the upstream changes the script and we miss any changes. Testing locally, it seems that the current upstream script seems to run fine. (if you use the gcc patch I posted elsewhere here to fix darwin trampoline detection)
