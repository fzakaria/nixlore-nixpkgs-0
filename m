From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libxml2: 2.14.6 -> 2.15.0
Date: Fri, 03 Oct 2025 21:05:37 +0000
Message-ID: <444599.rc2403347273@nixpkgs.nixlore.dev>
In-Reply-To: <444599.rc2403232993@nixpkgs.nixlore.dev>
References: <444599@nixpkgs.nixlore.dev> <444599.rc2403232993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444599#discussion_r2403347273
X-GitHub-Login: GrimmTheShrimp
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

done :+1:
