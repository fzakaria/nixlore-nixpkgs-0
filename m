From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.9.14 -> 0.4.9.15
Date: Wed, 28 Oct 2026 14:11:49 +0000
Message-ID: <580068.rc4401617842@nixpkgs.nixlore.dev>
In-Reply-To: <580068.rc4401550470@nixpkgs.nixlore.dev>
References: <580068@nixpkgs.nixlore.dev> <580068.rc4401550470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580068#discussion_r4401617842
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
> @@ -46,11 +46,11 @@ in
> [...]
>    pname = "tor";
> -  version = "0.4.9.14";
> +  version = "0.4.9.15";
>  
>    src = fetchurl {
>      url = "https://dist.torproject.org/tor-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-GCRJrByP9DJ42ie2mwIEDhHQPQMn222RJuQZDsYjXko=";
> +    hash = "sha256-GRH1shamgU7RQ6CLvP8cbcltLKO1Bd+aIYdggKkpY/M=";

hmm, maybe something to consider. this isn't something we do in many other places, and i don't really want to move away from sri hashes given that we're trying to standardize on those pretty heavily.

personally, i just rerun the update script for the package, which handles gpg verification. do you think this is a more useful property than that? there are also the local conversion commands (`nix hash to-sri`/whatever cppnix recommends) which should make converting relatively easy.
