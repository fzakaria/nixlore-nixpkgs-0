From: "daef" <daef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of aws-lc in Rust crates
Date: Mon, 09 Nov 2026 13:19:26 +0000
Message-ID: <570938.c6741059294@nixpkgs.nixlore.dev>
In-Reply-To: <570938@nixpkgs.nixlore.dev>
References: <570938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570938#issuecomment-6741059294
X-GitHub-Login: daef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two packages are missing from the list: `schildi-revenge` and `tsukimi` (the latter already has #585083).

Both build fine as far as `cargo-auditable` is concerned, because neither runs cargo through its own `cargoBuildHook`: `schildi-revenge` has a Gradle task invoke it (`:matrixRustBindings:buildDesktopSdk`), `tsukimi` has meson/ninja do it. The exported variable still reaches them, so they fail the same way:

```
warning: aws-lc-sys@0.45.0: Environment Variable found 'AWS_LC_SYS_USE_SYSTEM': '1'
thread 'main' panicked at .../aws-lc-sys-0.45.0/builder/main.rs:767:9:
AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
```

That may be worth noting for the list as a whole: any package whose cargo run is driven by another build system is invisible to the scan that produced it, so the list is likely short by more than these two.

On Hydra `schildi-revenge` is red for an unrelated reason (`Could not find org.jetbrains.compose.desktop:desktop-jvm-linux-arm64:1.12.2`), which hides this failure behind an earlier one.

Locally I build both of them, plus codex from the list (#585124), with dontCargoUseSystemLibs = true, which restores the vendored AWS-LC.
