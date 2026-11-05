From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 21:16:59 +0000
Message-ID: <583190.rc4486173295@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.8f92a5b17173@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.8f92a5b17173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4486173295
X-GitHub-Login: mosra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +    hash = "sha256-39l6el0Ha0l+URrfaNtEpy7WZQKlt79z42Z7BWnF3TE=";
> +  };
> +in
> +
> +# Real Nix assertions that evaluate immediately and throw an error if false
> +assert lib.assertMsg (
> +  !(withFreetypeFont && withHarfBuzzFont)
> +) "magnum-plugins: withFreetypeFont and withHarfBuzzFont cannot be enabled at the same time.";

The `cmake_dependent_option()` syntax is a bit confusing, but what happens is that if `MAGNUM_WITH_HARFBUZZFONT` is enabled, `MAGNUM_WITH_FREETYPEFONT` gets implicitly enabled as well (because it's a dependency). In other words, the two options aren't mutually exclusive, it's just that one implies the other.

(Same for CgltfImporter -> GltfImporter and OpenGexImporter -> OpenDdl dependencies below but those are deprecated and so you'd likely remove them anyway.)
