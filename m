From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.ghostel: 0.47 -> 0.48
Date: Thu, 30 Jul 2026 00:37:22 +0000
Message-ID: <547165.c5124905075@nixpkgs.nixlore.dev>
In-Reply-To: <547165@nixpkgs.nixlore.dev>
References: <547165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547165#issuecomment-5124905075
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not request _all_ maintainers for review?

---



> I think the `emacsPackages.*` top level attr is an alias that exists for the purpose of making emacs packages available[1](#user-content-fn-1-0505ac02924afb6e9b92a040466801c5) on https://search.nixos.org,

Yes.  Other than that, I cannot think of a use case where `emacsPackages` should be used.  It is a bit of unfortunate that we have to use `emacsPackages` to make them available on search due to limitation of nix.  `emacsPackages` is very likely to be used incorrectly by users.

BTW, the footnote is not quite correct.  A few more `git blame` will give a more correct result.

BTW, not only on https://search.nixos.org, but also commands like `nix-env -qaP` or something similar.

> but the canonical one is emacs.pkgs.*

No.  I also do not think `emacs.pkgs.foo` is the canonical form, but it is much better than `emacsPackages.foo`, so I use it.  Almost always, when I say `emacs.pkgs.foo`, I actually mean `emacs.pkgs.foo`, `emacs-pgtk.pkgs.foo`, `emacs-nox.pkgs.foo` and more.

> I’d rather we all use the same one, for the sake of consistency.

I do not tell PR authors to change from `emacsPackages.foo` to `emacs.pkgs.foo` because 1) it is a bit of nitpicking which can harm their PR experience and 2) I do not have enough energy to do that😅.
