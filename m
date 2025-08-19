From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Tue, 19 Aug 2025 18:07:10 +0000
Message-ID: <434890.c3201703052@nixpkgs.nixlore.dev>
In-Reply-To: <434890@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#issuecomment-3201703052
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge @GaetanLepage So I dug into this a little more and it seems like the main issue is that the nix-wrapped cc in the stdenv doesn't support multiple build targets (e.g wasm32-unknown-unknown). My initial experiment was to override the stdenv to `clangStdenv` in the `buildRustPackage` but that ran into a similar issue. So instead I force the `preBuild` to use the unwrapped `clang` by setting the `CC_wasm32_unknown_unknown` env var and `CFLAGS_wasm32_unknown_unknown`.
