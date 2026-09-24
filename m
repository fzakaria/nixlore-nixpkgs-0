From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.pgroonga: 4.0.5 -> 4.0.9
Date: Thu, 24 Sep 2026 20:35:59 +0000
Message-ID: <566413.rc4098220523@nixpkgs.nixlore.dev>
In-Reply-To: <566413.rc4097371281@nixpkgs.nixlore.dev>
References: <566413@nixpkgs.nixlore.dev> <566413.rc4097371281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566413#discussion_r4098220523
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
> @@ -11,28 +13,35 @@
> [...]
> -  makeFlags = [
> -    "HAVE_XXHASH=1"
> -    "HAVE_MSGPACK=1"
> -    "MSGPACK_PACKAGE_NAME=msgpack-c"
> +  mesonFlags = [
> +    (lib.mesonEnable "message_pack" true)
> +    # upstream's test suite needs ruby
> +    (lib.mesonBool "test" false)

> Is there something else going on that prevents us from running them?

yes, tbh I didn't initially think it was worth digging into, but it ended up being not too much effort to get them running
