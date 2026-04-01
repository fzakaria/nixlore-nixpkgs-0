From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leanPackages: own toolchain, lake --packages, Hydra visibility, manual
Date: Wed, 01 Apr 2026 14:10:35 +0000
Message-ID: <505174.rc3022364286@nixpkgs.nixlore.dev>
In-Reply-To: <505174.rc3021997035@nixpkgs.nixlore.dev>
References: <505174@nixpkgs.nixlore.dev> <505174.rc3021997035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505174#discussion_r3022364286
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/lean4.section.md b/doc/languages-frameworks/lean4.section.md
> @@ -0,0 +1,51 @@
> [...]
> +leanPackages.overrideScope (
> +  self: super: {
> +    lean4 = myCustomLean4;
> +  }
> +)
> +```
> +
> +The `lean4` supplied by `leanPackages` is binary-patched to ensure that the Lean language server discovers the wrapped `lake` rather than an unwrapped one. This is necessary because Lake's `serve` subcommand has a vexing invocation pattern: it derives `LAKE` from `IO.appPath` and unconditionally sets it in the spawned environment, bypassing any wrapper. The binary patch rewrites store path references so that this discovery mechanism finds the correct binary, enabling LSP integration — including the InfoView, which requires Lean-specific protocol extensions — without improper mutation of the user's project directory.

The binary patching is routine store path replacement and should be reasonably robust. Respecting a `LAKE` env var override might not be straightforward — it appears that Lake intentionally derives `LAKE` from `IO.appPath`, and the variable does not appear to be intended as an input to Lake itself. This might be difficult to satisfactorily address without upstream prioritization.

The trace validation bypass is unlikely to be upstreamable, but the intended source patching semantics should be clear to maintainers.
