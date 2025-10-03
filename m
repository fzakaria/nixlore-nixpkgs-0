From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libxml2: 2.14.6 -> 2.15.0
Date: Fri, 03 Oct 2025 20:08:31 +0000
Message-ID: <444599.rc2403232993@nixpkgs.nixlore.dev>
In-Reply-To: <444599.patch.521c833c169d@nixpkgs.nixlore.dev>
References: <444599@nixpkgs.nixlore.dev> <444599.patch.521c833c169d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444599#discussion_r2403232993
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
> @@ -64,6 +64,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  patches = [
> +    # too_many_elements test fails with libxml 2.15.0,
> +    # because libxml2 no longer updates the element count
> +    # before erroring out, which breaks the librsvg limit check.
> +    #
> +    # This is okay, because the error is still detected.
> +    # The error is simply not reported accurately.
> +    ./expect-any-error-too-many-elements.patch

Please mention the upstream issue for future reference (I know you posted it, but still):

https://gitlab.gnome.org/GNOME/librsvg/-/issues/1201
