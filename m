From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: properly skip gettext on musl
Date: Wed, 02 Dec 2026 16:51:09 +0000
Message-ID: <569476.rc4773045495@nixpkgs.nixlore.dev>
In-Reply-To: <569476.patch.3c6687c88905@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev> <569476.patch.3c6687c88905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476#discussion_r4773045495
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

I think my suggestion was at least partly an error: `NO_SYS_POLL_H=1` *isn't* related to whether we have gettext, so that should still be gated by `stdenv.hostPlatform.isMusl`.

```suggestion
  ++ lib.optional stdenv.hostPlatform.isMusl "NO_SYS_POLL_H=1"
  ++ lib.optional (!withGettext) "NO_GETTEXT=YesPlease"
```

If you're happy for me to push to this PR, I'm happy to finish this up and get it merged.
