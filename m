From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: add p7zip as dependency to allow Unity Hub to extract Windows Build Support
Date: Mon, 06 Apr 2026 18:26:13 +0000
Message-ID: <500431.rc3040979473@nixpkgs.nixlore.dev>
In-Reply-To: <500431.rc3040632031@nixpkgs.nixlore.dev>
References: <500431@nixpkgs.nixlore.dev> <500431.rc3040632031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500431#discussion_r3040979473
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
> @@ -105,6 +106,12 @@ stdenv.mkDerivation rec {
> [...]
>          vulkan-loader
>  
> +        # Unity Editor 2017 and 2018 specific dependencies
> +        libcap
> +        libGLU
> +        gtk2
> +        gnome2.GConf
> +

Ok, but just removing this does straight up break the older Unity versions which are still a thing you can access via UnityHub and sometimes even have to because of a project being old and hard to migrate.

So, is there an alternative fix? Because just not fixing it doesnt feel like a solution at all in my opinion 

Also i dont know if that matters but this isnt a new package needed it, it had it before and then it was removed because the package broke.
