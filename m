From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Sun, 04 Oct 2026 14:20:10 +0000
Message-ID: <513484.rc4178036038@nixpkgs.nixlore.dev>
In-Reply-To: <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r4178036038
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -315,6 +328,10 @@ stdenv.mkDerivation (finalAttrs: {
>        ]
>      }"
>      --suffix XDG_DATA_DIRS : "${adwaita-icon-theme}/share")
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    # Prevent GIMP from overriding the relocatable runtime paths set by Nix.

Please be more specific. I assume you mean something like the following:

```suggestion
    # Prevent GIMP from overriding `GDK_PIXBUF_MODULE_FILE` environment variable set by `wrapGAppsHook`.
```

Since `PATH` and `XDG_DATA_DIRS` are appended:

https://gitlab.gnome.org/GNOME/gimp/-/blob/67cefc7ac309474c1c95cad2ee26dc67cacdbddb/app/main.c#L480
