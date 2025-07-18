From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk*: Update Jetbrains Java Runtime packages
Date: Fri, 18 Jul 2025 06:50:08 +0000
Message-ID: <426285.rc2215150642@nixpkgs.nixlore.dev>
In-Reply-To: <426285.patch.50fbd3334953@nixpkgs.nixlore.dev>
References: <426285@nixpkgs.nixlore.dev> <426285.patch.50fbd3334953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426285#discussion_r2215150642
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -156,8 +164,13 @@ jdk.overrideAttrs (oldAttrs: rec {
> [...]
>      unzip
>      rsync
> +    shaderc # glslc
>    ] ++ oldAttrs.nativeBuildInputs;
>  
> +  buildInputs = [
> +    vulkan-headers
> +  ] ++ oldAttrs.buildInputs;

```suggestion
  ] ++ oldAttrs.buildInputs or [ ];
```
this one's safer
