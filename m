From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eilmeldung: init at 1.7.2
Date: Sun, 09 Aug 2026 14:23:19 +0000
Message-ID: <550571.rc3744103130@nixpkgs.nixlore.dev>
In-Reply-To: <550571.patch.d241d4632b68@nixpkgs.nixlore.dev>
References: <550571@nixpkgs.nixlore.dev> <550571.patch.d241d4632b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550571#discussion_r3744103130
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    sqlite
> +  ];
> +
> +  BINDGEN_EXTRA_CLANG_ARGS = lib.concatStringsSep " " [
> +    "-I${glib.dev}/include/glib-2.0"
> +    "-I${glib.out}/lib/glib-2.0/include/"
> +  ];
> +

```suggestion
  passthru.updateScript = nix-update-script { }
```
Autoupdater. A bot will open a PR if there are new version and if it was able to build and test successfully. You'll just need to review it following its instructions.

Just don't forget to add nix-update-script as an input
