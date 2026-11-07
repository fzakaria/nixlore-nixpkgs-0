From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Sat, 07 Nov 2026 09:25:05 +0000
Message-ID: <583977.r5811315643@nixpkgs.nixlore.dev>
In-Reply-To: <583977@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977#pullrequestreview-5811315643
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@marienz 

Nice findings, as always!  It is interesting to read your debugging process in https://github.com/marienz/nix-doom-emacs-unstraightened/issues/148.

Note that `typst-ts-mode` has worked around this issue by manually expanding the `define-compilation-mode` macro.  See https://codeberg.org/meow_king/typst-ts-mode/issues/103.  That workaround is available in NonGNU-devel ELPA.  I have posted a comment to ask them to cut a new release for that workaround to reach NonGNU ELPA.

There is risk in backporting a patch, even for seemingly safe ones.  I have asked upstream Emacs to backport these 3 fixes in bug#81819 and the Emacs maintainer refused to do so.  Quoting Emacs maintainer's reply:

> Sorry, no.  They are non-trivial changes with non-negligible risk of unintended consequences.

(Since bug#81819 is archived and I forgot to unarchive it before sending my message, you cannot see these messages.)

To sum up, I slightly prefer not backporting these fixes in Nixpkgs because the `typst-ts-mode` issue has been worked around and upstream Emacs decides not to backport them.

> See https://github.com/emacs-mirror/emacs/commits/master/lisp/emacs-lisp/loaddefs-gen.el (we could fetch the patches from that mirror too if Savannah is too slow / unreliable... I think it took 5 minutes to fetch the patches here).

I prefer another mirror https://github.com/emacsmirror/emacs which pulls from upstream Emacs repo [using `https://` protocol][1], instead of the `git://` protocol used by `emacs-mirror/emacs`.

[1]: https://github.com/emacsmirror/.savannah/blob/32c57885e52c8cc884b0dc8b00bd5f9c1894518f/.github/workflows/mirror-emacs.yml#L47-L48
