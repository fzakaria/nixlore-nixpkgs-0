From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: patch CVE-2026-108976
Date: Mon, 12 Oct 2026 20:05:18 +0000
Message-ID: <573262.rc4251885714@nixpkgs.nixlore.dev>
In-Reply-To: <573262.rc4251635681@nixpkgs.nixlore.dev>
References: <573262@nixpkgs.nixlore.dev> <573262.rc4251635681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573262#discussion_r4251885714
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

To reiterate, I do not have strong opinion on this, in case you do not see it.

> The maintainer did the effort to select the part that actually fixes the issue, and publish it separately.
> [...]
> To be precise, the includes filter the patch to leave exactly the changes published on the mailing list: https://www.openwall.com/lists/oss-security/2026/10/11/1
The patch fetched belongs to a commit in the emacs-31 branch, and will become eventually emacs-31.2.

Just to be clear, I knew this before commenting.  I propose including `doc/misc/tramp.texi` with the hope that the patch still applies cleanly.  Unfortunately, it is not the case, even for Emacs 31.1.

> I've been running nixpkgs-review on this PR for almost an hour, and the one by niriga is close to two. Mi inkling is to minimize the inital set of uncertainty, in order to achieve a successful test run ASAP.

I did not know you were running nixpkgs-review.  IMHO, nixpkgs-review won't help much for this kind of patches and building Emacs itself should be a good enough check.
