From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seastar: init at 25.05.0
Date: Sat, 28 Feb 2026 20:07:51 +0000
Message-ID: <495007.rc2867839292@nixpkgs.nixlore.dev>
In-Reply-To: <495007.patch.86d724874f42@nixpkgs.nixlore.dev>
References: <495007@nixpkgs.nixlore.dev> <495007.patch.86d724874f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495007#discussion_r2867839292
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seastar/package.nix b/pkgs/by-name/se/seastar/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "scylladb";
> +    repo = "seastar";
> +    tag = "seastar-${version}";
> +    hash = "sha256-d8n+razhGQZ9YV37Fp0RzKC0DHdwnohe87PgVSkymGA=";
> +  };
> +
> +  cmakeFlags = lib.optional useIoUring "-DSeastar_IO_URING=yes";

```suggestion
  cmakeFlags = lib.optional useIoUring (lib.cmakeBool "Seastar_IO_URING" true);
```
