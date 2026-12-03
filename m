From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: properly skip gettext on musl
Date: Thu, 03 Dec 2026 09:50:06 +0000
Message-ID: <569476.rc4782809053@nixpkgs.nixlore.dev>
In-Reply-To: <569476.rc4773045495@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev> <569476.rc4773045495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476#discussion_r4782809053
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -260,12 +261,11 @@ stdenv.mkDerivation (finalAttrs: {
>      "NO_INET_PTON="
>    ]
>    ++ (if stdenv.hostPlatform.isDarwin then [ "NO_APPLE_COMMON_CRYPTO=1" ] else [ "sysconfdir=/etc" ])
> -  ++ lib.optionals stdenv.hostPlatform.isMusl [
> +  ++ lib.optionals (!withGettext) [
>      "NO_SYS_POLL_H=1"
>      "NO_GETTEXT=YesPlease"
>    ]

*That* being said, I've just done some testing and I think `NO_SYS_POLL_H=1` is no longer relevant at all for building git with musl.

I've only tried that in a cross-compilation scenario – I don't have a setup to easily test native musl compilation – but it seems plausible that we can drop that flag entirely.

If we do, that should definitely be a separate commit, since that's a different change in behaviour and I'd want to be able to separate the two changes in `git bisect` or similar. But I do think it'd be fine to have that change as part of this PR.
