From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] git: fix flaky t7703 on ZFS by ignoring ls -l 'total' line
Date: Wed, 29 Apr 2026 19:36:35 +0000
Message-ID: <514713.rc3163677541@nixpkgs.nixlore.dev>
In-Reply-To: <514713.rc3160509495@nixpkgs.nixlore.dev>
References: <514713@nixpkgs.nixlore.dev> <514713.rc3160509495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514713#discussion_r3163677541
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -123,6 +123,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ./git-sh-i18n.patch
>      # Do not search for sendmail in /usr, only in $PATH
>      ./git-send-email-honor-PATH.patch
> +    # The 'total N' header from ls -l is unstable on ZFS and similar
> +    # filesystems, causing spurious failures.
> +    # https://github.com/NixOS/nixpkgs/issues/498789
> +    ./t7703-ignore-ls-total.patch

If this is going to the Git mailing list, I'd prefer to fetch the patch from the mailing list archives, as we do with the t1517 patch.
