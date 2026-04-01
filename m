From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leanPackages: own toolchain, lake --packages, Hydra visibility, manual
Date: Wed, 01 Apr 2026 21:53:03 +0000
Message-ID: <505174.rc3024851016@nixpkgs.nixlore.dev>
In-Reply-To: <505174.rc3021997035@nixpkgs.nixlore.dev>
References: <505174@nixpkgs.nixlore.dev> <505174.rc3021997035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505174#discussion_r3024851016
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

No upstream discussion about this specifically. We could file an issue asking for an override to pass along `LAKE`, though I'm not optimistic — Lean 4 wants to be its own package manager and purely packaging conveniences might not be well-received. The binary patching itself is store path replacement and should be reasonably robust. I'm more cautious about the source patching away cache validation, though Nix does not suffer from silent updates in the way Lake's validation is designed to guard against.
