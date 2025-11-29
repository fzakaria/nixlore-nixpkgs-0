From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system.build.images: warn if system.build.image is defined...
Date: Sat, 29 Nov 2025 01:43:19 +0000
Message-ID: <465102.rc2572713430@nixpkgs.nixlore.dev>
In-Reply-To: <465102.rc2572069612@nixpkgs.nixlore.dev>
References: <465102@nixpkgs.nixlore.dev> <465102.rc2572069612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465102#discussion_r2572713430
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
> @@ -81,22 +81,30 @@ in
> [...]
> -          inherit config filePath;
> -        };
> -      }
> -    ) imageConfigs
> -  );
> +  config.image.modules = imageModules;
> +  config.system.build.images =
> +    lib.warnIf (config.system.build ? image)

Okay understood, it was used to support legacy usage of importing specific files
