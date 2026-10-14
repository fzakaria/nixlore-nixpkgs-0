From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages: Plasma 6.7.5 -> 6.8
Date: Wed, 14 Oct 2026 13:17:02 +0000
Message-ID: <561955.rc4271262442@nixpkgs.nixlore.dev>
In-Reply-To: <561955.patch.88b6dc79b980@nixpkgs.nixlore.dev>
References: <561955@nixpkgs.nixlore.dev> <561955.patch.88b6dc79b980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561955#discussion_r4271262442
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -99,6 +99,11 @@ let
>          kzones = self.callPackage ./third-party/kzones { };
>          wallpaper-engine-plugin = self.callPackage ./third-party/wallpaper-engine-plugin { };
>        }
> +      // (lib.optionalAttrs config.allowAliases {
> +        kgamma = throw "kdePackages.kgamma was removed as it only worked in the X11 session, which is EOL upstream";
> +        kwin-x11 = throw "kdePackages.kgamma was removed as it is EOL upstream";

```suggestion
        kwin-x11 = throw "kdePackages.kwin-x11 was removed as it is EOL upstream";
```
