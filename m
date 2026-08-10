From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eilmeldung: init at 1.7.2
Date: Mon, 10 Aug 2026 16:10:02 +0000
Message-ID: <550571.rc3751245204@nixpkgs.nixlore.dev>
In-Reply-To: <550571.patch.d241d4632b68@nixpkgs.nixlore.dev>
References: <550571@nixpkgs.nixlore.dev> <550571.patch.d241d4632b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550571#discussion_r3751245204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    openssl
> +    libxml2
> +    sqlite
> +  ];
> +
> +  BINDGEN_EXTRA_CLANG_ARGS = lib.concatStringsSep " " [
> +    "-I${glib.dev}/include/glib-2.0"
> +    "-I${glib.out}/lib/glib-2.0/include/"

```suggestion
    "-I${lib.getDev glib}/include/glib-2.0"
    "-I${lib.getLib glib}/lib/glib-2.0/include/"
```
