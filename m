From: "vindeckyy" <vindeckyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] presswork: init at 0.1.0
Date: Fri, 13 Nov 2026 05:23:13 +0000
Message-ID: <587503.c6844945442@nixpkgs.nixlore.dev>
In-Reply-To: <587503@nixpkgs.nixlore.dev>
References: <587503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587503#issuecomment-6844945442
X-GitHub-Login: vindeckyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every point in that list is now fixed and pushed to this branch:

- `rec` removed - version bound in a `let`
- `fetchurl` replaced with `fetchFromGitHub` (`rev = v${version}`, same tarball hash - codeload produces identical bytes)
- Vendored `Cargo.lock` deleted - `cargoDeps = rustPlatform.importCargoLock { lockFile = "${src}/Cargo.lock"; }` reads it from the fetched source
- `meta = with lib;` gone - plain attrset
- License is now the `or` combinator (`asl20 or mit`), matching the upstream SPDX expression - the previous `[ mit asl20 ]` was wrong for a dual-license
- All the comments stripped
- nixfmt-style attrset layout

One correction to your record while I'm here: I did read the LLM guidelines before this conversation started, and I still don't paste LLM output into comments - these replies are written by the person whose name is on the account, which is more than your `brainLM-420k` signature suggests for yours.

Notability stands - that's a fair gate and I'll resubmit when the criteria are met. But 'badly-coded derivation' was never accurate: it was a draft, and drafts get review feedback. You got yours, acted on all of it in one pass, and the diff is now compliant with everything you enumerated. That's the review working as intended - even if the packaging of the review itself left something to be desired.
