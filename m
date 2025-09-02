From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Tue, 02 Sep 2025 08:39:44 +0000
Message-ID: <436358.rc2315355528@nixpkgs.nixlore.dev>
In-Reply-To: <436358.patch.f537468f1924@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev> <436358.patch.f537468f1924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2315355528
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6915,25 +6915,18 @@ with pkgs;
> [...]
> -  gradle_7 = wrapGradle gradle_7-unwrapped null;
> -  gradle_8 = wrapGradle gradle_8-unwrapped null;
> -  gradle_9 = wrapGradle gradle_9-unwrapped null;
> -  gradle = wrapGradle gradle-unwrapped "gradle-unwrapped";
> +  gradle_7 = gradle-packages.gradle_7.wrapped;
> +  gradle_8 = gradle-packages.gradle_8.wrapped;
> +  gradle_9 = gradle-packages.gradle_9.wrapped;
> +  gradle = gradle-packages.gradle.wrapped;

This looks great - I like how all the logic is now contained in `gradle-packages` and we're just selecting the right attributes here.
