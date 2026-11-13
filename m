From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo{,0}: fix darwin build with std::from_chars polyform
Date: Fri, 13 Nov 2026 16:17:08 +0000
Message-ID: <583607.rc4565778656@nixpkgs.nixlore.dev>
In-Reply-To: <583607.rc4517384858@nixpkgs.nixlore.dev>
References: <583607@nixpkgs.nixlore.dev> <583607.rc4517384858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583607#discussion_r4565778656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podofo/package.nix b/pkgs/by-name/po/podofo/package.nix
> @@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-DnFmqbGpeACwpib+my1Np4USBA6SBmG6QWmscOSqN5k=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [

True, but making the patch unconditionally makes sure that people on linux notice when it no longer applies. We can eat the one rebuild this triggers.
