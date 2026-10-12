From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Migrate several apache modules to finalAttrs
Date: Mon, 12 Oct 2026 21:31:37 +0000
Message-ID: <572610.rc4252507194@nixpkgs.nixlore.dev>
In-Reply-To: <572610.patch.73230461035b@nixpkgs.nixlore.dev>
References: <572610@nixpkgs.nixlore.dev> <572610.patch.73230461035b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572610#discussion_r4252507194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_crl/default.nix b/pkgs/servers/http/apache-modules/mod_crl/default.nix
> @@ -9,12 +9,12 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "mod_crl";
>    version = "0.2.4";
>  
>    src = fetchurl {
> -    url = "https://redwax.eu/dist/rs/${pname}-${version}.tar.gz";
> +    url = "https://redwax.eu/dist/rs/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

pname should be replaced with the literal string
