From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gjs: pkgsCross.aarch64-multiplatform.gjs fails on x86_64-linux
Date: Sun, 13 Sep 2026 00:28:33 +0000
Message-ID: <510081.c5649677354@nixpkgs.nixlore.dev>
In-Reply-To: <510081@nixpkgs.nixlore.dev>
References: <510081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510081#issuecomment-5649677354
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I retested this against current master. The reported failure no longer reproduces. Cross builds now set `-Dskip_gtk_tests=true` when `doCheck` is disabled, which was fixed by #461666.

The full AArch64 cross build also completed once I applied a separate SpiderMonkey fix for Rust 1.98[^1]. I think this issue can be closed.

[^1]: https://github.com/NixOS/nixpkgs/issues/480547#issuecomment-5649020899
