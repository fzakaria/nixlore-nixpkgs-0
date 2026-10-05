From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: properly skip gettext on musl
Date: Mon, 05 Oct 2026 13:22:35 +0000
Message-ID: <569476.rc4184448994@nixpkgs.nixlore.dev>
In-Reply-To: <569476.rc4168526745@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev> <569476.rc4168526745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476#discussion_r4184448994
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -149,30 +146,32 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # (Pull only on glibc)
> +
> +  postPatch =
> +    lib.optionalString (!stdenv.hostPlatform.isMusl) ''
> +      substituteInPlace git-sh-i18n.sh \
>          --subst-var-by gettext ${gettext}
> -    substituteInPlace contrib/credential/libsecret/Makefile \
> -        --replace-fail 'pkg-config' "$PKG_CONFIG"

There is a lot of the code for packaging Git that I expect was added to fix a problem that no longer exists, but the lack of comments make it difficult to verify what's still valuable, at least without digging through the commit history.

I have a task on my (far too long) to-do list to go through all the packaging code, remove the bits that can be safely removed, and add commentary justifications for the parts that remain.

I could well believe this is one of those parts that's no longer necessary or useful! But removing it should still be a deliberate change 😅
