From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfuck: init at 0.1
Date: Thu, 18 Sep 2025 16:03:30 +0000
Message-ID: <444032.rc2360071316@nixpkgs.nixlore.dev>
In-Reply-To: <444032.patch.99368bc9924e@nixpkgs.nixlore.dev>
References: <444032@nixpkgs.nixlore.dev> <444032.patch.99368bc9924e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444032#discussion_r2360071316
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elfuck/package.nix b/pkgs/by-name/el/elfuck/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "5e60852b1fc2f1b5eb5d8834152eeffd0f8b3597";
> +    hash = "sha256-/ZNnuqb9pO+GQcWXSK5lrQY9AcLAMuHWFnFk5Q6yq3c=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp src/elfuck $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -D src/elfuck -t $out/bin
    runHook postInstall
  '';
```
1. phases must remain adjustable, hence `runHook`
2. (optional, somewhat personal preference) GNU `install` takes a bit less space
