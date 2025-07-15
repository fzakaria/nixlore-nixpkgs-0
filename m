From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "emacs: disable native compilation on Darwin"
Date: Tue, 15 Jul 2025 20:39:14 +0000
Message-ID: <425558.rc2208622495@nixpkgs.nixlore.dev>
In-Reply-To: <425558.rc2208586879@nixpkgs.nixlore.dev>
References: <425558@nixpkgs.nixlore.dev> <425558.rc2208586879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425558#discussion_r2208622495
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix

The point is, if any lisp file is native-compiled when building Emacs and the duplicated RPATH issue exists, the Emacs build fails.  Like I just said, native compilation does happen in the Emacs build.  You can find many `eln` files in `lib/emacs/30.1/native-lisp/*/`.  So hydra builds Emacs fine means hydra doesn't have duplicated RPATH issue.
