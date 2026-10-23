From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.broadcom_sta: install module through modules_install
Date: Fri, 23 Oct 2026 10:19:42 +0000
Message-ID: <576651.rc4358496185@nixpkgs.nixlore.dev>
In-Reply-To: <576651.rc4358034789@nixpkgs.nixlore.dev>
References: <576651@nixpkgs.nixlore.dev> <576651.rc4358034789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576651#discussion_r4358496185
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -95,13 +98,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    cp wl.ko "$binDir"
> -    cp lib/LICENSE.txt "$docDir"
> +    local flagsArray=()
> +    concatTo flagsArray makeFlags makeFlagsArray
> +    KBUILD_NOPEDANTIC=1 make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \
> +      M="$PWD" "''${flagsArray[@]}" \
> +      INSTALL_MOD_PATH="$out" INSTALL_MOD_DIR=kernel/net/wireless DEPMOD=true \
> +      modules_install

I see, makes sense. First time touching this kind of package, thank you for the feedback. Gonna do a test and then force push changes.
