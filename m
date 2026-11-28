From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.majutsu: 0.6.0-unstable-2026-10-29 -> 0.7.0-unstable-2026-11-17
Date: Sat, 28 Nov 2026 10:28:12 +0000
Message-ID: <593369.c7237916415@nixpkgs.nixlore.dev>
In-Reply-To: <593369@nixpkgs.nixlore.dev>
References: <593369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593369#issuecomment-7237916415
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shunueda, what would you think about switching to tagged releases instead of the tip of `main`?

Last release (v0.7.0 tag [^1]) is literally only two commits behind the tip[^2], and one of them is just dropping the `compat` dependency and depending explicitly on Emacs 31.1.

Note that `emacs-macport` is still stuck at 30.x, so switching to the v0.7.0 release would allow to fix this package for that old Emacs, provided that the `compat` dependency is added conditionally).

We would then benefit from a reduced churn, since we’d only get updates for each new release, instead of each new bunch of commits. Since the pace of development of the project seems to have slowed down a bit, after having matured enough, there seems to be less need for a bleeding edge tracking.  We are late for the 26.11 release branch cut off, but we could always backport the change, I think it is easily justifiable.

At any rate, I’d appreciate your review of this PR when you are able to.

Thanks!

[^2]: https://github.com/0WD0/majutsu/releases/tag/v0.7.0
[^1]: https://github.com/0WD0/majutsu/compare/v0.7.0...main
