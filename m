From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbsigntool: make unused-but-set-variable non-fatal for gcc 16
Date: Thu, 02 Jul 2026 11:19:09 +0000
Message-ID: <537411.rc3512600240@nixpkgs.nixlore.dev>
In-Reply-To: <537411.rc3511391935@nixpkgs.nixlore.dev>
References: <537411@nixpkgs.nixlore.dev> <537411.rc3511391935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537411#discussion_r3512600240
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbsigntool/package.nix b/pkgs/by-name/sb/sbsigntool/package.nix
> @@ -61,6 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
>      automake --add-missing -Wno-portability
>    '';
>  
> +  # GCC 16's unused variable analysis is more advanced, leading to a build
> +  # failure since sbsigntool builds with -Wno-error.
> +  configureFlags = [ "CFLAGS=-Wno-error=unused-but-set-variable" ];

Clang does support it, see https://clang.llvm.org/docs/UsersManual.html#options-to-control-error-and-warning-messages for -Wno-error and https://clang.llvm.org/docs/DiagnosticsReference.html#wunused-but-set-variable for the specific warning
