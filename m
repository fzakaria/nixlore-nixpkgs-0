From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 21:15:14 +0000
Message-ID: <583190.rc4486154875@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.8f92a5b17173@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.8f92a5b17173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4486154875
X-GitHub-Login: mosra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +) "magnum-plugins: withCgltfImporter and withGltfImporter cannot be enabled at the same time.";
> +
> +assert lib.assertMsg (
> +  !(withOpenDdl && withOpenGexImporter)
> +) "magnum-plugins: withOpenDdl and withOpenGexImporter cannot be enabled at the same time.";
> +
> +assert lib.assertMsg (!withIcoImporter || (withPngImporter && withStbImageImporter))
> +  "magnum-plugins: withIcoImporter requires both withPngImporter and withStbImageImporter to be enabled (at least for tests).";

Sorry, the tests were missing a bunch of checks that skip given test case if the dependency isn't found. Fixed in mosra/magnum-plugins@d4da56662318ba37f58c33d487100ea590c505ec. So you also don't need the comment at line 42 anymore.
