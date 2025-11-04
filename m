From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.XLConnect: fix build
Date: Tue, 04 Nov 2025 19:52:17 +0000
Message-ID: <458515.rc2491874515@nixpkgs.nixlore.dev>
In-Reply-To: <458515.patch.686354856b09@nixpkgs.nixlore.dev>
References: <458515@nixpkgs.nixlore.dev> <458515.patch.686354856b09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458515#discussion_r2491874515
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2501,6 +2501,79 @@ let
> [...]
> +          cp ${commons-codec} inst/java/commons-codec-1.18.0.jar
> +          cp ${commons-io} inst/java/commons-io-2.18.0.jar
> +          cp ${SparseBitSet} inst/java/SparseBitSet-1.3.jar
> +        '';
> +
> +        postPatch = ''
> +          substituteInPlace R/onLoad.R \
> +            --replace-fail 'system2("java",' 'system2("${pkgs.jdk}/bin/java",'

```suggestion
            --replace-fail 'system2("java",' 'system2("${lib.getExe pkgs.jre_headless}",'
```
