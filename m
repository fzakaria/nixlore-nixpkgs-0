From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: patch CVE-2026-108976
Date: Mon, 12 Oct 2026 19:30:26 +0000
Message-ID: <573262.rc4251635681@nixpkgs.nixlore.dev>
In-Reply-To: <573262.patch.68665701b8fc@nixpkgs.nixlore.dev>
References: <573262@nixpkgs.nixlore.dev> <573262.patch.68665701b8fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573262#discussion_r4251635681
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -112,6 +112,15 @@ in
> [...]
> +      (fetchpatch {
> +        name = "CVE-2026-108976.patch";
> +        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=044b0203267db3b7912325d076d79a79000afe75";
> +        hash = "sha256-kHS75QQhYun5tgZQ7FEQHp95URW0E4iY6MDk1wQBxVk=";
> +        includes = [
> +          "lisp/net/tramp-archive.el"
> +          "lisp/net/tramp.el"
> +        ];

Why not include the manual change?  What about using the whole patch, i.e., removing `includes`?

To be clear, I have no strong opinion on this.
