From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 24 Aug 2025 05:05:47 +0000
Message-ID: <436358.rc2296511195@nixpkgs.nixlore.dev>
In-Reply-To: <436358.patch.f537468f1924@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev> <436358.patch.f537468f1924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2296511195
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6943,25 +6943,10 @@ with pkgs;
> [...]
> -  gradle_9-unwrapped = callPackage gradle-packages.gradle_9 { };
> -  gradle-unwrapped = gradle_8-unwrapped;
>  
> -  gradle_7 = wrapGradle gradle_7-unwrapped null;
> -  gradle_8 = wrapGradle gradle_8-unwrapped null;
> -  gradle_9 = wrapGradle gradle_9-unwrapped null;
> -  gradle = wrapGradle gradle-unwrapped "gradle-unwrapped";
> +  gradle-packages = callPackage ../development/tools/build-managers/gradle { };

I don't think this particularly matters for nixpkgs-vet after all, since it's not a derivation.
