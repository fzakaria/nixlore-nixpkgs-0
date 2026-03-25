From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qtile: enable (most) tests
Date: Wed, 25 Mar 2026 13:00:09 +0000
Message-ID: <502350.rc2988062269@nixpkgs.nixlore.dev>
In-Reply-To: <502350.rc2979932483@nixpkgs.nixlore.dev>
References: <502350@nixpkgs.nixlore.dev> <502350.rc2979932483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502350#discussion_r2988062269
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -105,7 +120,72 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    # Probably won't work in the Nix sandbox due to `xcffib.ConnectionException`
> +    "test_urgent_hook_fire"
> +
> +    # require svg support for gdk-pixbuf
> +    # Pixbuf error: Unrecognized image file format
> +    "test_get_cairo_surface"
> +    "TestImg"
> +    "test_images_good"

> nope, does not work :<

Adding `librsvg` to `checkInputs` (host platform's dependencies for tests) makes these tests succeed. (I just checked that locally).
