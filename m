From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-desktop: init at 25.04.9.2-2
Date: Fri, 01 May 2026 14:47:17 +0000
Message-ID: <485564.rc3173623250@nixpkgs.nixlore.dev>
In-Reply-To: <485564.patch.474b7b36c875@nixpkgs.nixlore.dev>
References: <485564@nixpkgs.nixlore.dev> <485564.patch.474b7b36c875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485564#discussion_r3173623250
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collabora-desktop/package.nix b/pkgs/by-name/co/collabora-desktop/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    npmRoot = "browser";
> +  };
> +
> +  passthru = {
> +    libreoffice = callPackage (pkgs.path + "/pkgs/applications/office/libreoffice/default.nix") {
> +      variant = "collabora-coda";
> +      withFonts = true;
> +    };

If I had to guess, using `libreoffice` probably failed because of [`hiPrio`](https://github.com/NixOS/nixpkgs/blob/9ed693b2657dc1f08446533a55eb1d57219f68c8/pkgs/top-level/all-packages.nix#L9712), but this seems to work:

```suggestion
    libreoffice = libreoffice-collabora.override {
      variant = "collabora-coda";
      withFonts = true;
    };
```
