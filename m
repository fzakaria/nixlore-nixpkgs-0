From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: patch CVE-2026-108976
Date: Mon, 12 Oct 2026 19:41:18 +0000
Message-ID: <573262.rc4251713071@nixpkgs.nixlore.dev>
In-Reply-To: <573262.rc4251635681@nixpkgs.nixlore.dev>
References: <573262@nixpkgs.nixlore.dev> <573262.rc4251635681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573262#discussion_r4251713071
X-GitHub-Login: panchoh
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

The maintainer posted the changes as a security fix for the CVE, applicable to Emacs 31.1, and I stuck with it.
The rest of the extended patch applies changes to the documentation, and to a set of tests.
I haven't checked if they apply cleanly to Emacs 31.1, but it very well might not.
The maintainer did the effort to select the part that actually fixes the issue, and publish it separately. My thinking is that he knows better.

I've been running nixpkgs-review on this PR for almost an hour, and the one by niriga is close to two. Mi inkling is to minimize the inital set of uncertainty, in order to achieve a successful test run ASAP.
