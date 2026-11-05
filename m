From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 20:59:27 +0000
Message-ID: <583190.rc4485998269@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.dfcd43e0b01b@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.dfcd43e0b01b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4485998269
X-GitHub-Login: mosra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-examples/package.nix b/pkgs/by-name/ma/magnum-examples/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +
> +  # The following examples are currently failing:
> +
> +  # fails
> +  # unit tests for magnum's withVulkan fail
> +  withTexturedtriangleVulkanExample ? false,
> +  withTriangleVulkanExample ? false,
> +  # withTriangleSokolExample fails with:

This example builds only if magnum itself is built with `MAGNUM_TARGET_GL` and `MAGNUM_WITH_GL` disabled, which practically removes all functionality except for the math library and asset pipeline. 

I should probably mention that in docs or somewhere.
