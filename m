From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove hallucinated npmDepsFetcherVersion 3
Date: Sun, 02 Aug 2026 10:45:39 +0000
Message-ID: <548225.rc3698741330@nixpkgs.nixlore.dev>
In-Reply-To: <548225.rc3696963104@nixpkgs.nixlore.dev>
References: <548225@nixpkgs.nixlore.dev> <548225.rc3696963104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548225#discussion_r3698741330
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glitchtip/frontend.nix b/pkgs/by-name/gl/glitchtip/frontend.nix
> @@ -21,11 +21,12 @@ buildNpmPackage (finalAttrs: {
>  
>    nodejs = nodejs_22;
>  
> +  npmDepsFetcherVersion = 2;

No, it previously used fetcher version 1 so it was working just fine, but the npm hook needs to know what fetcher version it is supposed to use, it must match with the fetchNpmDeps call, which is implicitly done if you just specify npmDepsHash.
