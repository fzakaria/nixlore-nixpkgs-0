From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vkd3d-proton: 3.0.1 -> 3.2, add derivation with DLLs
Date: Sat, 18 Jul 2026 16:57:37 +0000
Message-ID: <541792.rc3608786994@nixpkgs.nixlore.dev>
In-Reply-To: <541792.rc3608731297@nixpkgs.nixlore.dev>
References: <541792@nixpkgs.nixlore.dev> <541792.rc3608731297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541792#discussion_r3608786994
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
> @@ -4,47 +4,72 @@
> [...]
> +          license = with lib.licenses; [ lgpl21Plus ];
> +          maintainers = [ ];
> +          platforms = if isWindows then lib.platforms.windows else wine.meta.platforms;
> +        };
> +      }
> +      // lib.optionalAttrs isWindows {
> +        mesonBuildType = "release";
> +      }

I do not know, how meson reacts to a build type "".  One could use `mesonBuildType = if isWindows "release" else "plain"`. Do you consider it an improvement?
