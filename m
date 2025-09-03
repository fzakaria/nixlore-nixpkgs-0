From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Wed, 03 Sep 2025 07:42:11 +0000
Message-ID: <436358.rc2318070926@nixpkgs.nixlore.dev>
In-Reply-To: <436358.rc2315355528@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev> <436358.rc2315355528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2318070926
X-GitHub-Login: numinit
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

Ideally we can make all-packages.nix simpler over time :-)
