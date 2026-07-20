From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Mon, 20 Jul 2026 00:36:15 +0000
Message-ID: <513484.rc3611633341@nixpkgs.nixlore.dev>
In-Reply-To: <513484.rc3564047041@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.rc3564047041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r3611633341
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -265,19 +302,33 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = true;
>  
> +  mesonCheckFlags = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # in-build-gimp.py mutates plug-in rpaths with install_name_tool.
> +    # Running tests in parallel can make those mutations race.
> +    "--num-processes=1"

I have found the upstream issue: https://gitlab.gnome.org/GNOME/gimp/-/work_items/14236

It is closed, I have cleaned this up
