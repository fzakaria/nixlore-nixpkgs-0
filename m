From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manager-io-server: init at 25.12.21.3153
Date: Fri, 26 Dec 2025 16:00:08 +0000
Message-ID: <474240.rc2648403248@nixpkgs.nixlore.dev>
In-Reply-To: <474240.patch.2b96639da925@nixpkgs.nixlore.dev>
References: <474240@nixpkgs.nixlore.dev> <474240.patch.2b96639da925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474240#discussion_r2648403248
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manager-io-server/package.nix b/pkgs/by-name/ma/manager-io-server/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    # Keep upstream executable name (ManagerServer) and preserve caller PWD
> +    makeWrapper "$bin" "$out/bin/ManagerServer" \
> +      --set ASPNETCORE_ENVIRONMENT Production \
> +      --set DOTNET_SYSTEM_GLOBALIZATION_INVARIANT 0 \
> +      --prefix LD_LIBRARY_PATH : "$appDir:${rpath}"
> +  '';
> +

You could add here `passthru.updateScript = ./update.sh;` and create a custom update script.

Here's one that updates multiple hashes which you could base from: https://github.com/NixOS/nixpkgs/blob/07a10049568ea27678d4b78f34857ad45a05f679/pkgs/by-name/yo/yourkit-java/update.sh
