From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 24 Aug 2025 20:43:25 +0000
Message-ID: <436358.rc2296800709@nixpkgs.nixlore.dev>
In-Reply-To: <436358.rc2296607677@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev> <436358.rc2296607677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2296800709
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6943,25 +6943,18 @@ with pkgs;
> [...]
> -  gradle_7 = wrapGradle gradle_7-unwrapped null;
> -  gradle_8 = wrapGradle gradle_8-unwrapped null;
> -  gradle_9 = wrapGradle gradle_9-unwrapped null;
> -  gradle = wrapGradle gradle-unwrapped "gradle-unwrapped";
> +  gradle_7 = gradle_7-unwrapped.wrap null;
> +  gradle_8 = gradle_8-unwrapped.wrap null;
> +  gradle_9 = gradle_9-unwrapped.wrap null;
> +  gradle = gradle-unwrapped.wrap "gradle-unwrapped";

Yeah, and I realized that we're doubling up on the unwrapped function call to gen' too.
