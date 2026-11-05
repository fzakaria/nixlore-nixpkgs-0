From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 21:31:58 +0000
Message-ID: <583190.rc4486321956@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.f7fc918b7602@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.f7fc918b7602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4486321956
X-GitHub-Login: mosra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-extras/package.nix b/pkgs/by-name/ma/magnum-extras/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +assert lib.assertMsg (
> +  !(withUi && !magnum.args.withGlxApplication)
> +) "magnum-extras: withUi=true requires magnum needs to be built with withGlxApplication=true";
> +
> +assert lib.assertMsg (
> +  !(withUiGallery && !magnum.args.withGlxApplication)
> +) "magnum-extras: withUi=true requires magnum needs to be built with withGlxApplication=true";

I don't think there's such a direct dependency for either the Ui library or the `magnum-ui-gallery`, except for GL tests, which you don't enable in either repo.
