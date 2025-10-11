From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] swiftPackages.*: 5.8 -> 5.10.1
Date: Sat, 11 Oct 2025 20:54:05 +0000
Message-ID: <447292.rc2423128744@nixpkgs.nixlore.dev>
In-Reply-To: <447292.patch.19d240b6197c@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev> <447292.patch.19d240b6197c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292#discussion_r2423128744
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/sourcekit-lsp/default.nix b/pkgs/development/compilers/swift/sourcekit-lsp/default.nix
> @@ -40,6 +41,10 @@ stdenv.mkDerivation {
>      ncursesInput
>    ];
>  
> +  env.LD_LIBRARY_PATH = lib.optionalString stdenv.hostPlatform.isLinux (
> +    lib.makeLibraryPath [ Dispatch ]
> +  );

Something is definitely messed up about our Swift toolchain to make this necessary. (But it was already messed up, so I’m not expecting you to fix it! Hopefully Randy figures it out…)
