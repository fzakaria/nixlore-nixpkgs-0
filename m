From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: make bundled pip prefer the system CA bundle
Date: Thu, 29 Oct 2026 16:22:27 +0000
Message-ID: <576524.rc4414963227@nixpkgs.nixlore.dev>
In-Reply-To: <576524.patch.7604e13189e1@nixpkgs.nixlore.dev>
References: <576524@nixpkgs.nixlore.dev> <576524.patch.7604e13189e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576524#discussion_r4414963227
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -706,6 +706,10 @@ stdenv.mkDerivation (finalAttrs: {
>        # Include a sitecustomize.py file
>        cp ${../sitecustomize.py} $out/${sitePackages}/sitecustomize.py
>      ''
> +    + optionalString withOpenssl ''

pip is bundled even in `python3Minimal` where this is false.
