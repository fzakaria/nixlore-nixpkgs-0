From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system.build.images: warn if system.build.image is defined...
Date: Fri, 28 Nov 2025 16:07:09 +0000
Message-ID: <465102.rc2572069612@nixpkgs.nixlore.dev>
In-Reply-To: <465102.patch.c0da60564f2b@nixpkgs.nixlore.dev>
References: <465102@nixpkgs.nixlore.dev> <465102.patch.c0da60564f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465102#discussion_r2572069612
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

I don't understand, how is it possible to assign value to `system.build.image`?
