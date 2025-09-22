From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:45:05 +0000
Message-ID: <444470.rc2369373386@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369185526@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369185526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369373386
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
> @@ -19,6 +19,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-gDBLnDBup5kyfwHZp1Sb2ygxd4kYJjHxtU9FEbQgbdY=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isCygwin [
> +    ./cygwin-fix-symver.patch
> +  ];

I've done that and added the cygwin condition to the revert-able cleanup commit.
