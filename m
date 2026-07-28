From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systems: add wasip2
Date: Tue, 28 Jul 2026 08:12:15 +0000
Message-ID: <537433.c5101626221@nixpkgs.nixlore.dev>
In-Reply-To: <537433@nixpkgs.nixlore.dev>
References: <537433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537433#issuecomment-5101626221
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The present state of the PR is a hack, but it seems to work and removes the need for the downstream hack of injecting the linker in derivations.

Thank you for the great work! Indeed this removed the need of providing lld and wasm-component-ld as `nativeBuildInputs` for `rustPlatform.buildRustPackage`, but overriding the linker through `env.RUSTFLAGS = "-C linker=wasm-component-ld";` still seems to be required.
Without it, it attempts to link through clang (`/nix/store/sx601cxp6rz9mpbld72c4gm7vydx1884-wasm32-wasip2-clang-wrapper-21.1.8/bin/wasm32-wasip2-cc" "-flavor" "wasm" "--export" "chdir" "--export" ...`) and then fails because of the wasm-component-ld specific flavor and export flags.
