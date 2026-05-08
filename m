From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Fri, 08 May 2026 18:49:19 +0000
Message-ID: <441878.rc3210698765@nixpkgs.nixlore.dev>
In-Reply-To: <441878.patch.cbd8fa59860e@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev> <441878.patch.cbd8fa59860e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r3210698765
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7951,6 +7951,13 @@ with pkgs;
> [...]
>    );
>  
> +  home-assistant-custom-themes = lib.recurseIntoAttrs (
> +    lib.packagesFromDirectoryRecursive {
> +      inherit callPackage;
> +      directory = ../servers/home-assistant/custom-themes;
> +    }
> +  );

```suggestion
  home-assistant-themes = lib.recurseIntoAttrs (
    lib.packagesFromDirectoryRecursive {
      inherit callPackage;
      directory = ../servers/home-assistant/themes;
    }
  );
```
