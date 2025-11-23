From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Sun, 23 Nov 2025 12:22:10 +0000
Message-ID: <460970.r3497699329@nixpkgs.nixlore.dev>
In-Reply-To: <460970@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#pullrequestreview-3497699329
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am still against this PR because

- a small variant does not meet [the new package requirement][0]
- even if it meets the requirement, people looking for a small variant probably have their own definition of "small":
  - Your original small variant is [different][1] from nix-emacs-ci's.
  - To get even smaller, some people may disable `withCsrc` and/or deleting unneeded `.el`, `.elc`, `*NEWS*`, `PROBLEMS`, `icons`, `info`, `man`, `images`, `refcards`, `tutorials`.
  - To get better performance, some people may not want to disable `withNativeCompilation`.
- It is [not hard][2] to get a small variant using `override`.

[0]: https://github.com/NixOS/nixpkgs/blob/fde16189feaa6eaa81bcf9fe54988d92145e9d41/pkgs/README.md?plain=1#L27-L50
[1]: https://github.com/NixOS/nixpkgs/pull/460970#discussion_r2525393097
[2]: https://github.com/NixOS/nixpkgs/pull/460970#discussion_r2554026626
