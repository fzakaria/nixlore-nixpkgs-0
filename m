From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: avoid references to original version
Date: Thu, 14 May 2026 22:23:11 +0000
Message-ID: <518279.r4293856412@nixpkgs.nixlore.dev>
In-Reply-To: <518279@nixpkgs.nixlore.dev>
References: <518279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518279#pullrequestreview-4293856412
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I started refactoring this and most other sections of the chromium derivation a long time ago, that I have yet to finish and publish, and I agree this change overall.

I just want to note that the savings of this change in practice are unlikely to be noticed by most `enableWideVine = true` users, since this is not cached on `cache.nixos.org` and you still need the "original version" to build the version with WideVine.

Meaning while this does reduce the resulting closure for those few users, most of them will still end up with both copies on their disk. But this is fine.

This will, however, cause a merge conflict on `staging-next` because of #500743.

I suggest we can either wait for #517946 to be merged into `master`, after which you will have to rebase your PR. Or you rebase your PR onto `staging-next` now and change the base branch of this PR to `staging-next`. Either one of these options is fine with me, and you will have to rebase either way.

For the latter option see [CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging](https://github.com/NixOS/nixpkgs/blob/171c11d2f86b4579fc4b4cd69590016bf23684a1/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) and replace `staging` with `staging-next`.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
