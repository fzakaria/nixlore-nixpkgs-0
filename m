From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: properly skip gettext on musl
Date: Fri, 02 Oct 2026 18:23:34 +0000
Message-ID: <569476.rc4168585428@nixpkgs.nixlore.dev>
In-Reply-To: <569476.patch.3c6687c88905@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev> <569476.patch.3c6687c88905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476#discussion_r4168585428
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -149,30 +146,32 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  postPatch = ''
> -    # Fix references to gettext introduced by ./git-sh-i18n.patch
> -    substituteInPlace git-sh-i18n.sh \
> +  ]
> +  ++ lib.optional (!stdenv.hostPlatform.isMusl) ./git-sh-i18n.patch;
> +  # Fix references to gettext.sh at runtime: hard-code it to
> +  # ${pkgs.gettext}/bin/gettext.sh instead of assuming gettext.sh is in $PATH
> +  # (Pull only on glibc)

I think the commentary here is a bit confusing. Generally the comments should appear immediately before the code they're talking about, not after. I also think "Pull only on glibc" isn't super clear; I'm not sure what "pull" is intended to mean here, and the comment assumes (a) that glibc and musl are  the only options, and (b) that the reader will know this.

I'd like to move the comment above the code, and rewrite the parenthetical to something like "Skip on musl as it has no gettext" (assuming that's correct; I'm not clear on why we disable gettext for musl...).
