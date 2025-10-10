From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pagefind: update wasm-bindgen-cli dependency to the latest version
Date: Fri, 10 Oct 2025 09:48:45 +0000
Message-ID: <450285.rc2419129382@nixpkgs.nixlore.dev>
In-Reply-To: <450285.rc2418977826@nixpkgs.nixlore.dev>
References: <450285@nixpkgs.nixlore.dev> <450285.rc2418977826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450285#discussion_r2419129382
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
> @@ -66,14 +66,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      inherit (finalAttrs) src;
> +    patches = [ ./web-cargo-lock.patch ];
> +    prePatch = ''
> +      cd ..
> +    '';
> +    postPatch = ''
> +      cd pagefind_web
> +    '';

I'll do that and remove the pre/post scripts 👍

I didn't want to have a duplicate patch in two files.
Maybe there's a better way of handling it that I don't know about.

`Cargo.lock` and `pagefind_web/Cargo.lock` are patched in `buildRustPackage`. But `fetchCargoVendor` gets the original source (`inherit (finalAttrs) src;`). so I needed to patch `pagefind_web/Cargo.lock` again.

Is it possible to use the `patchPhase` output here? I guess it makes more sense to just have two separate patch files.
