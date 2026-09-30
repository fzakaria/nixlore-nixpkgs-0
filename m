From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: 2025.6.1 -> 2026.8.1
Date: Wed, 30 Sep 2026 02:29:30 +0000
Message-ID: <548416.rc4140250931@nixpkgs.nixlore.dev>
In-Reply-To: <548416.rc4140224548@nixpkgs.nixlore.dev>
References: <548416@nixpkgs.nixlore.dev> <548416.rc4140224548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548416#discussion_r4140250931
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix

yaak-wasm uses sqlite-wasm-rs, which requires a Clang with WebAssembly support ([upstream](https://github.com/mountain-loop/yaak/blob/7f302536168585be4603aea09491a78b75c57070/crates/yaak-wasm/Cargo.toml#L36)). The Nix CC wrapper adds -fzero-call-used-regs=used-gpr, which is unsupported for wasm32, so use the unwrapped Clang specifically for that target. This fixes the current build error on darwin.
