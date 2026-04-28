From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hytale-launcher: init
Date: Tue, 28 Apr 2026 21:45:41 +0000
Message-ID: <514526.rc3157412378@nixpkgs.nixlore.dev>
In-Reply-To: <514526.patch.68aad6082fd6@nixpkgs.nixlore.dev>
References: <514526@nixpkgs.nixlore.dev> <514526.patch.68aad6082fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514526#discussion_r3157412378
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    # convert -fuzz 10% logo-h.webp -trim -background transparent -gravity center -extent 1154x1154 -resize 512x512 logo.png
> +    postInstall = ''
> +      install -Dm444 ${./logo.png} $out/share/icons/hicolor/512x512/apps/hytale-launcher.png
> +    '';
> +
> +    meta = {
> +      description = "Official launcher for Hytale";
> +      longDescription = "Official launcher for Hytale, an upcoming block-based game from Hypixel Studios";

```suggestion
      longDescription = ''
      Official launcher for Hytale, an upcoming block-based game from Hypixel Studios.
      
      NOTE: This package is a simply a script which downloads and installs the Hytale launcher flatpak at *runtime*. From the first install, the launcher version is managed entirely by the Hytale launcher itself, meaning this package is **not reproducible**. 
      See discussions on [this pull request](https://github.com/NixOS/nixpkgs/pull/479368) for more context on why this method was chosen. 
      '';
```

Feel free to change the wording but I think it's important that we make clear that this package directly installs the flatpak and is not a native nix package
