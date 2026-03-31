From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Tue, 31 Mar 2026 10:47:17 +0000
Message-ID: <452306.c4161691206@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#issuecomment-4161691206
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I've reworked the approach based on your feedback. The standalone wrapper script is gone.

Instead of silently dropping flags, the new revision handles flag compatibility at three levels:

1. **cc-wrapper** — natively recognizes flang (`isFlang`), strips only `-frandom-seed=*` (which the reproducible-build hook injects and flang can't accept), and uses the existing `hardeningUnsupportedFlags` mechanism for the rest
2. **Driver patches backported from upstream** — flang now warns on common gfortran flags (`-fbuiltin`, `-fexpensive-optimizations`) instead of hard-erroring, and suggests `-Xflang` instead of `-Xclang` in diagnostics
3. **Tests** — `driver-flags` test verifies all of the above behavior, including that no flags are silently swallowed

No user-supplied flags are dropped. Flags that flang doesn't support either produce a proper diagnostic (via backported patches) or are never injected in the first place (via cc-wrapper / hardeningUnsupportedFlags).

Ready for another look when you have time.
