From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Wed, 08 Oct 2025 13:29:35 +0000
Message-ID: <427863.rc2413870565@nixpkgs.nixlore.dev>
In-Reply-To: <427863.patch.d7abdeb938c8@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev> <427863.patch.d7abdeb938c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#discussion_r2413870565
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  ++ lib.optional stdenv.hostPlatform.isMinGW windows.pthreads;
> +
> +  env.NIX_LDFLAGS = toString (
> +    lib.optionals stdenv.hostPlatform.isMinGW [
> +      "-lpthread"
> +      "-lws2_32"
> +    ]
> +  );

```suggestion
  env.NIX_LDFLAGS = lib.escapeShellArgs (
    lib.optionals stdenv.hostPlatform.isMinGW [
      "-lpthread"
      "-lws2_32"
    ]
  );
```
