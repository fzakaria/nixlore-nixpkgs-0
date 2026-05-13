From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeroclaw: 0.5.1 -> 0.7.5; update maintainer
Date: Wed, 13 May 2026 11:33:45 +0000
Message-ID: <519665.rc3233804418@nixpkgs.nixlore.dev>
In-Reply-To: <519665.rc3232688380@nixpkgs.nixlore.dev>
References: <519665@nixpkgs.nixlore.dev> <519665.rc3232688380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519665#discussion_r3233804418
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
> @@ -10,7 +10,9 @@ buildNpmPackage (finalAttrs: {
>  
>    sourceRoot = "${finalAttrs.src.name}/web";
>  
> -  npmDepsHash = "sha256-4+raDJ7+w+RpdeZs2PJL10IWzfoT5B3EpOxsLUnlrRc=";
> +  npmDepsHash = "sha256-DVL9kov8y1Eh3BM2Rpw+KbTDL6/AvT/epknM2X/Gf3E=";
> +
> +  patches = [ ./add-api-generated-stub.patch ];

Upstream generates this file at build time by running the gateway binary → OpenAPI spec → `openapi-typescript`. Can't run the gateway in the Nix build, hence the stub.

The exported types are `export type` only, erased by Vite — zero runtime impact. Patch needed on every bump unless upstream commits the file or drops the import.
