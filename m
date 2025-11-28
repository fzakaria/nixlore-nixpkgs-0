From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system.build.images: warn if system.build.image is defined...
Date: Fri, 28 Nov 2025 17:07:38 +0000
Message-ID: <465102.rc2572175448@nixpkgs.nixlore.dev>
In-Reply-To: <465102.rc2572069612@nixpkgs.nixlore.dev>
References: <465102@nixpkgs.nixlore.dev> <465102.rc2572069612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465102#discussion_r2572175448
X-GitHub-Login: phaer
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

All "image builders" in nixpkgs, as defined by `imageModules`, and a few others (e.g. systemd-repart) do expose that attribute. It is used by e.g. `nixos-rebuild build-image`. 

The problem here is that those images do generally not compose. I.e. if your closure already includes, say, `google-compute-image.nix` and you want to build `system.build.images.amazon`, not only `system.build.images` would collide but many others (i.e. `fileSystems`) as well.

Still, if you are only interested in a single image, you'd probably continue to just import e.g. `google-compute-image` into your closure. We still want to support that, but warn users if they use system.build.images in the very same closure.

Does that make sense?
