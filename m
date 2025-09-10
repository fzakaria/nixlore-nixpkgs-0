From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.25 -> 1.26
Date: Wed, 10 Sep 2025 13:59:42 +0000
Message-ID: <432586.rc2336866773@nixpkgs.nixlore.dev>
In-Reply-To: <432586.patch.32a82178cc8e@nixpkgs.nixlore.dev>
References: <432586@nixpkgs.nixlore.dev> <432586.patch.32a82178cc8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432586#discussion_r2336866773
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdbm/package.nix b/pkgs/by-name/gd/gdbm/package.nix
> @@ -9,20 +9,14 @@
> [...]
> -    # Remove on next release.
> -    ./upstream-darwin-clock-nanosleep-fix.patch
> -    ./upstream-lockwait-test-fixes.patch
> -    ./upstream-musl-ssize_t-fix.patch
> -  ]
> -  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
> +  patches = lib.optionals stdenv.hostPlatform.isFreeBSD [
>      ./freebsd-patch-src-lock-c.patch

[This seems to have been applied now too.](https://git.gnu.org.ua/gdbm.git/commit/src/lock.c?id=2cb9effa454ca4ce3ebb47d6ce442d6784700c52)
