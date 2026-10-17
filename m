From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: CVE-2026-108976 backport broke tramp
Date: Sat, 17 Oct 2026 14:07:04 +0000
Message-ID: <575236.c6234866443@nixpkgs.nixlore.dev>
In-Reply-To: <575236@nixpkgs.nixlore.dev>
References: <575236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575236#issuecomment-6234866443
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report.

I guess backporting `tramp-get-connection-local-criteria` should fix it.  Gentoo goes the opposite way: it [only backports][1] the change of `tramp-user-regexp`.  At first glance, the added checks in `tramp-dissect-file-name` seem useful to me.  So I slightly prefer backporting `tramp-get-connection-local-criteria`.

[1]: https://gitweb.gentoo.org/proj/emacs-patches.git/tree/emacs/30.2/07_all_tramp-2.patch

I can take a closer look at it in a few hours.
