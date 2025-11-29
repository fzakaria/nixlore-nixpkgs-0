From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noriskclient-launcher: init at 0.6.14
Date: Sat, 29 Nov 2025 23:45:53 +0000
Message-ID: <464650.rc2573252950@nixpkgs.nixlore.dev>
In-Reply-To: <464650.rc2572706236@nixpkgs.nixlore.dev>
References: <464650@nixpkgs.nixlore.dev> <464650.rc2572706236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464650#discussion_r2573252950
X-GitHub-Login: maevii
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

Yeah, if those do it like this already it should be fine. It might be more "correct" to do it as I described, but just for the sake of easier maintenance it makes sense to keep it the same as those two.
