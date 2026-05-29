From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-switch: init at 3.15.0
Date: Fri, 29 May 2026 15:07:55 +0000
Message-ID: <524489.rc3325214601@nixpkgs.nixlore.dev>
In-Reply-To: <524489.patch.9e7f02648690@nixpkgs.nixlore.dev>
References: <524489@nixpkgs.nixlore.dev> <524489.patch.9e7f02648690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524489#discussion_r3325214601
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    comment = finalAttrs.meta.description;
> +    categories = [
> +      "Development"
> +      "Utility"
> +    ];
> +    mimeTypes = [ "x-scheme-handler/ccswitch" ];
> +    startupWMClass = "cc-switch";
> +  });

Non-linux platforms (at least the BSDs) also use desktop entry files. I'd suggest getting rid of the check for correctness reasons.

```suggestion
  desktopItems = [
    (makeDesktopItem {
      name = "cc-switch";
      desktopName = "CC Switch";
      exec = "cc-switch";
      icon = "cc-switch";
      comment = finalAttrs.meta.description;
      categories = [
        "Development"
        "Utility"
      ];
      mimeTypes = [ "x-scheme-handler/ccswitch" ];
      startupWMClass = "cc-switch";
    })
  ];
```

Also, if you're going to depend on the meta, you might as well also depend on `mainProgram`.

```suggestion
  desktopItems = [
    (makeDesktopItem {
      name = "cc-switch";
      desktopName = "CC Switch";
      exec = finalAttrs.meta.description;
      icon = "cc-switch";
      comment = finalAttrs.meta.mainProgram;
      categories = [
        "Development"
        "Utility"
      ];
      mimeTypes = [ "x-scheme-handler/ccswitch" ];
      startupWMClass = "cc-switch";
    })
  ];
```
