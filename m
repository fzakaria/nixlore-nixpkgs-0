From: "caass" <caass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc: built without Lua support on aarch64-darwin since apple-sdk_26 26.5
Date: Sat, 11 Jul 2026 23:28:41 +0000
Message-ID: <540900.c4949149487@nixpkgs.nixlore.dev>
In-Reply-To: <540900@nixpkgs.nixlore.dev>
References: <540900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540900#issuecomment-4949149487
X-GitHub-Login: caass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, Claude also suggested the following remediations. It's a big jump for me to go from "AI helped me troubleshoot" to "AI tells me how to fix it", and an even bigger to land at "AI told me to tell you this is the root cause" -- so I wanted to include these in a follow-up comment, not the original issue:

> **Suggested fixes (in rough order of leverage):**
>
> - Force the flags on for `pandoc-cli` in the Haskell overrides (`enableCabalFlag "lua"` / `appendConfigureFlag "-flua"`, likewise `-fserver`).  A *forced* flag whose deps can't build becomes a loud build failure → Hydra catches it, it never reaches the cache.
> - A `passthru.tests` / installCheck asserting `pandoc --version` reports `+lua`, so any future toolchain change that silently drops the feature fails CI. This is the class-level guard — it isn't specific to this SDK bump.
> - Upstream hardening (jgm/pandoc): mark the `lua`/`server` flags `manual: True` so Cabal can never auto-disable them. (Optional follow-up; pandoc itself is not broken.)
> - Root cause: fix the SDK-26.5 static-link regression for the Lua C bindings.

If I can confirm any of these actually fix the regression, I'll file the PR! This is my first time submitting an issue to nixpkgs, so please let me know if there's anything else I can do or something I've done wrong!
