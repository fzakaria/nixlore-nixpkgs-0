From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zcode: init at 3.10.1
Date: Fri, 18 Sep 2026 04:21:09 +0000
Message-ID: <557501.rc4043775743@nixpkgs.nixlore.dev>
In-Reply-To: <557501.patch.ce0fadd31bee@nixpkgs.nixlore.dev>
References: <557501@nixpkgs.nixlore.dev> <557501.patch.ce0fadd31bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557501#discussion_r4043775743
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zc/zcode/package.nix b/pkgs/by-name/zc/zcode/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +        hash = "sha256-HezuwB4FRaTH+OJlFiabHoRd/DUkWYsWVeOLxhrL8Is=";
> +      };
> +      aarch64-linux = fetchurl {
> +        url = "https://cdn-zcode.z.ai/zcode/electron/releases/${finalAttrs.version}/linux-arm64/ZCode-${finalAttrs.version}-linux-arm64.deb";
> +        hash = "sha256-Irebq+OwD7b7/PfcwDO3VkpzT1PfTyiZjBhVYHEoayw=";
> +      };
> +    }
> +    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

How about extracting this to a separate `sources.json`?  Then you could add a update script that generate this file on updates.  Also, you can use `attrNames` for `meta.platforms`.
