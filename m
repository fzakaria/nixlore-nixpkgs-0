From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Sat, 11 Jul 2026 11:32:44 +0000
Message-ID: <513484.rc3564047041@nixpkgs.nixlore.dev>
In-Reply-To: <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r3564047041
X-GitHub-Login: jtojnar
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

This sounds like a important issue that should be raised upstream.
