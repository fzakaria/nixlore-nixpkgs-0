From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_linux:_non=E2=80=90trivial_builder_clean?= =?utf-8?q?=E2=80=90ups?=
Date: Thu, 08 Oct 2026 17:25:15 +0000
Message-ID: <571142.c6065369221@nixpkgs.nixlore.dev>
In-Reply-To: <571142@nixpkgs.nixlore.dev>
References: <571142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571142#issuecomment-6065369221
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed now; `KBUILD_OUTPUT` was getting set to `/build/build` in `$dev/lib/modules/…/build/Makefile`.

I considered just building directly into the final build tree location (it also leaks into e.g. some Rust `.rmeta` files and the kernel’s debug information), which would simplify the builder logic, but it’d also slow down builds for people who configure a `tmpfs` Nix build directory; not sure if that’s worth it or not.
