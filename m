From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Thu, 13 Nov 2025 08:46:15 +0000
Message-ID: <460970.rc2522366274@nixpkgs.nixlore.dev>
In-Reply-To: <460970.patch.db2196874a80@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev> <460970.patch.db2196874a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#discussion_r2522366274
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix

> Size comparison using nix path-info -Sh .#emacs30-small/pgtk/nox though this over-estimates the size so the number shouldn't be taken exactly as is in terms of closure size increase on typical systems, but it still illustrates this point.

It seems the major part of closure diff comes from gcc used by the native compilation feature of Emacs.

> Introduces a new variant of Emacs named "emacs-small" that is a build of emacs with the least amount of features compiled in. This is useful for users that only want to use/study Emacs' base feature set or have the smallest possible installation of Emacs.

I do not think emacs-small meets [the new package requirement][1], especially the 3rd point "How realistic is it that it will be used by other people?".

---

BTW, you do not introduce "emacs-small". You introduce "emacs30-small". I guess you forget to add an "alias" for it `emacs-small = emacs30-small;`.

[1]: https://github.com/NixOS/nixpkgs/blob/fde16189feaa6eaa81bcf9fe54988d92145e9d41/pkgs/README.md?plain=1#L27-L50
