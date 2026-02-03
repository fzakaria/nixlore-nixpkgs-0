From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Tue, 03 Feb 2026 19:11:47 +0000
Message-ID: <483099.rc2760597827@nixpkgs.nixlore.dev>
In-Reply-To: <483099.patch.fbbca38ddee3@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev> <483099.patch.fbbca38ddee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#discussion_r2760597827
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -1,30 +1,325 @@
> [...]
> +      "Database"
> +    ];
> +    startupNotify = true;
> +    mimeTypes = [
> +      "x-scheme-handler/zotero"
> +      "text/plain"
> +    ];
> +  };

```suggestion
  desktopItems = [
    (makeDesktopItem {
      name = "zotero";
      exec = "zotero -url %U";
      icon = "zotero";
      comment = finalAttrs.meta.description;
      desktopName = "Zotero";
      genericName = "Reference Management";
      categories = [
        "Office"
        "Database"
      ];
      startupNotify = true;
      mimeTypes = [
        "x-scheme-handler/zotero"
        "text/plain"
      ];
    })
  ];
```

The [`copyDesktopItems`](https://github.com/NixOS/nixpkgs/blob/6cac49ddd6af4e11cfecd4a6f33653468254e44b/pkgs/build-support/setup-hooks/copy-desktop-items.sh#L27) hook looks for `desktopItems` not `desktopItem`.
