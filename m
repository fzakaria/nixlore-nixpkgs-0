From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.89.0 -> 0.92.0
Date: Sun, 25 Jan 2026 19:16:35 +0000
Message-ID: <483705.c3797113809@nixpkgs.nixlore.dev>
In-Reply-To: <483705@nixpkgs.nixlore.dev>
References: <483705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483705#issuecomment-3797113809
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Upstream context (platform notes):**

The upstream project documents that the network proxy uses BoringSSL via `rama-tls-boring` and requires a native toolchain and **CMake** to build on macOS/Linux/Windows.  
Additionally, Unix socket proxying is macOS-specific.

Ref: https://github.com/openai/codex/tree/rust-v0.91.0/codex-rs/network-proxy#platform-notes

This explains local `aarch64-darwin` build failures when `cmake` / `git` are missing and motivates adding them to `nativeBuildInputs`.
