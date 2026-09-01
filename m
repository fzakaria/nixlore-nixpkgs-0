From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 01 Sep 2026 11:19:30 +0000
Message-ID: <557896.rc3903567216@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3899955472@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3899955472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3903567216
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +                (lib.cmakeFeature "CMAKE_LINKER_TYPE" "LLD") # Darwin fails to link correctly using ld64 (see above).
> +              ];
> +
> +            # Make sure LLDB can find the Swift compiler shared libraries.
> +            postInstall =
> +              (old.postInstall or "")
> +              + lib.optionalString stdenv.hostPlatform.isElf ''
> +                for output in $outputs; do

In my defense, the LLVM packaging wasn’t using `__structuredAttrs` while I worked on this. When it’s disabled, `$outputs` is a space-separated string. Howeve,r I should have used `getAllOutputNames`. I’ll push a fix using that instead, so it doesn’t matter whether `__structuredAttrs` is eanbled.
