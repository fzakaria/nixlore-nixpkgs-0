From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 24 Aug 2025 10:39:38 +0000
Message-ID: <436358.rc2296607677@nixpkgs.nixlore.dev>
In-Reply-To: <436358.patch.f537468f1924@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev> <436358.patch.f537468f1924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2296607677
X-GitHub-Login: wolfgangwalther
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

Would this be a tad clearer? Not sure.

```suggestion
  gradle_7 = gradle-packages.gradle_7.wrap null;
  gradle_8 = gradle-packages.gradle_8.wrap null;
  gradle_9 = gradle-packages.gradle_9.wrap null;
  gradle = gradle-unwrapped.wrap "gradle-unwrapped";
```

(not sure what to do about the last one)
