From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.90.0 -> 1.91.0
Date: Tue, 04 Nov 2025 19:32:36 +0000
Message-ID: <457185.rc2491824520@nixpkgs.nixlore.dev>
In-Reply-To: <457185.patch.6dc97c4c8730@nixpkgs.nixlore.dev>
References: <457185@nixpkgs.nixlore.dev> <457185.patch.6dc97c4c8730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457185#discussion_r2491824520
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -238,6 +232,11 @@ stdenv.mkDerivation (finalAttrs: {
>        # doesn't work) to build a linker.
>        "--disable-llvm-bitcode-linker"
>      ]
> +    ++ optionals (!fastCross && stdenv.targetPlatform.config != "wasm32-unknown-none") [

I trust that the `!fastCross` is correct, though I haven't tested it.
