From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsPackages.evil-ghostel: goes out of sync with ghostel
Date: Wed, 22 Jul 2026 23:45:12 +0000
Message-ID: <544713.c5052763121@nixpkgs.nixlore.dev>
In-Reply-To: <544713@nixpkgs.nixlore.dev>
References: <544713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544713#issuecomment-5052763121
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since nixpkgs provides a version of ghostel different than what's on MELPA, it needs to manually keep evil-ghostel in sync as well, or evil-ghostel will randomly break as ghostel updates (or vice versa)

Yes, a mismatch between dependencies is normal in nixpkgs' emacsPackages 
like tdlib and telega and elpa outdated version and url.
There is no good method to keep sync unless making evil-ghostel as a
manual package as well. However, manual packaging ghostel is for its zig
module building, but no such needs on evil-ghostel. I don't want to
increase the complexity on packaging.

In recent PR, we have changed the ghostel from
unstable to stable version in manual packages. You can use
emacsPacakges.melpaStablePackages.evil-ghostel to match them.
However, the nixpkgs emacs packages aren't synced as frequently as
r-rynantm. I suggest to use emacs-overlay instead.

If it is really matter for you, you can replace emacsPackages.ghostel with
emacsPackages.melpaStablePackages.ghostel (or emacsPacakges.melpaPackages.ghostel)
and download/compile zig module by yourself to avoid the mismatch.
