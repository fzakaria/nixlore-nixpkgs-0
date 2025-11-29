From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noriskclient-launcher: init at 0.6.14
Date: Sat, 29 Nov 2025 10:09:51 +0000
Message-ID: <464650.rc2572932014@nixpkgs.nixlore.dev>
In-Reply-To: <464650.rc2572706236@nixpkgs.nixlore.dev>
References: <464650@nixpkgs.nixlore.dev> <464650.rc2572706236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464650#discussion_r2572932014
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noriskclient-launcher/package.nix b/pkgs/by-name/no/noriskclient-launcher/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  buildInputs = [
> +    glib-networking
> +    gsettings-desktop-schemas
> +  ];
> +
> +  runtimeDependencies = lib.optionalString stdenv.hostPlatform.isLinux (
> +    lib.makeLibraryPath [

It should be. It's just checking if the host is linux and after that it's creating the list. The packaging is inspired by `prismlauncher` and [modrinth-app](https://github.com/NixOS/nixpkgs/blob/99f46bca379339c1613b172229a87636e75ff7a8/pkgs/by-name/mo/modrinth-app/package.nix#L47-L48). So I assumed this was fine.
