From: "dhl" <dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-pack: 0.15.0 -> 0.15.1
Date: Fri, 30 Oct 2026 19:14:54 +0000
Message-ID: <580981.c6531477156@nixpkgs.nixlore.dev>
In-Reply-To: <580981@nixpkgs.nixlore.dev>
References: <580981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580981#issuecomment-6531477156
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hythera I've made a mistake in my local `yaak` build test and merged 0.15.1 prematurely -- my apologies.

0.15.1 would take the build target from the `CARGO_BUILD_TARGET` env var first, then Cargo config.toml, then fall through to `wasm32-unknown-unkonwn`. Since `CARGO_BUILD_TARGET` is already set by `rust.lib`, I think the sensible way to get `yaak` to build again is to explicitly set CARGO_BUILD_TARGET to the wasm32.

I've opened https://github.com/NixOS/nixpkgs/pull/581089 to fix `yaak` build
