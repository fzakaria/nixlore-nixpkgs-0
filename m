From: "jxcl" <jxcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: use llvmPackages_23
Date: Tue, 27 Oct 2026 00:07:36 +0000
Message-ID: <578990.c6430340561@nixpkgs.nixlore.dev>
In-Reply-To: <578990@nixpkgs.nixlore.dev>
References: <578990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578990#issuecomment-6430340561
X-GitHub-Login: jxcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM 23 changed their profiling output. Rust 1.99 expects the newer profiling output and so will segfault if it's been built with an older LLVM: https://hydra.nixos.org/build/350182570/step/4/log

This is currently causing the nixpkg `cargo-llvm-cov` to fail to build, but that package will also need updating as well. Fixing this but not that package stops the segfaults but causes the error:
> raw profile version mismatch: Profile uses raw profile format version = 11; expected version = 10
