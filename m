From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] lib.modules: yet another batch of performance improvements
Date: Sat, 14 Nov 2026 01:56:31 +0000
Message-ID: <586292.c6869771105@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292#issuecomment-6869771105
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 206419c - `unifyModuleSyntax` is exported as `lib.unifyModuleSyntax` / `lib.modules.unifyModuleSyntax`, and I found using GitHub code search there are callers outside nixpkgs using file key m order. Let's keep the reordered version private and export a compatibility wrapper. Also, the signature comment has the arguments reversed.

Fixed. Added a comment to the original, so we can remove it from public access someday.

> https://github.com/NixOS/nixpkgs/pull/586292/commits/c6d76a9517baeaad464c520bab2cefe0535bdf1b - This commit moves `dischargeProperties` out of `addErrorContext`, so errors from `mkIf (throw …)`, a non-bool `mkIf`, and `mkMerge [ (throw …) ]` no longer say which file the definition came from. My sense is that wrapping the whole `if value ? _type then … else [ def ]` in the single addErrorContext restores it, and the eval stats don't suffer.

Fixed, and added your tests in a follow-up commit. Can confirm that the tests passed before the original commit, failed after, and now pass.

> fa09807 - Why `v.matchedOptions or [ ]`? Every branch sets `matchedOptions`, and `[ ]` would be the wrong type.

Code left-in from when I was trying something out. Fixed.

> c9d510e - Let's squash this commit into cffdcee, which is where that `or [ ]` was introduced.

Done.
