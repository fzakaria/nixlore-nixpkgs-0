From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ulfius: fix dependencies propagation.
Date: Thu, 08 Jan 2026 17:17:45 +0000
Message-ID: <478129.rc2673208608@nixpkgs.nixlore.dev>
In-Reply-To: <478129.patch.683c8abee8d7@nixpkgs.nixlore.dev>
References: <478129@nixpkgs.nixlore.dev> <478129.patch.683c8abee8d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478129#discussion_r2673208608
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ulfius/package.nix b/pkgs/by-name/ul/ulfius/package.nix
> @@ -29,23 +40,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ++ lib.optional withWebsockets zlib;
> +
> +  cmakeFlags = [
> +    ("-DWITH_CURL=" + (if withCurl then "ON" else "OFF"))
> +    ("-DWITH_JANSSON=" + (if withJson then "ON" else "OFF"))
> +    ("-DWITH_GNUTLS=" + (if withHttps || withWebsockets then "ON" else "OFF"))
> +    ("-DWITH_YDER=" + (if withLogger then "ON" else "OFF"))
> +    ("-DBUILD_UWSC=" + (if withUwsc && withWebsockets then "ON" else "OFF"))

Can't we use `cmakeBool` here ?
