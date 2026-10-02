From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: properly skip gettext on musl
Date: Fri, 02 Oct 2026 19:21:02 +0000
Message-ID: <569476.rc4169040867@nixpkgs.nixlore.dev>
In-Reply-To: <569476.rc4168585428@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev> <569476.rc4168585428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476#discussion_r4169040867
X-GitHub-Login: dmkhitaryan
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

> I think the commentary here is a bit confusing. Generally the comments should appear immediately before the code they're talking about, not after. I also think "Pull only on glibc" isn't super clear; I'm not sure what "pull" is intended to mean here, and the comment assumes (a) that glibc and musl are the only options, and (b) that the reader will know this.

I'll just remove that extra comment, since in retrospect it offers little value (and already-present musl-related setup in the package aren't commented on either).

> (assuming that's correct; I'm not clear on why we disable gettext for musl...).

I was going off of those lines in the `git` package
```Nix
++ lib.optionals stdenv.hostPlatform.isMusl [
    "NO_SYS_POLL_H=1"
    "NO_GETTEXT=YesPlease"
  ]
  ```
That's because musl doesn't have the same `i18n` locale support like glibc does, it's very basic in comparison. Overall, there is little use for `gettext` in this case. The problem is, with current setup, that dependency leaks into final closure *despite* only being a build-time dependency. That means `gitMinimal` takes up about 65MB, about a third of which,  24-25 MB is `gettext`. It's a fairly sizeable deadweight.
