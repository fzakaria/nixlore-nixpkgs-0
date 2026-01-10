From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-ce: Do not move the JDK `release` file to `share/`
Date: Sat, 10 Jan 2026 07:06:44 +0000
Message-ID: <468293.rc2678398310@nixpkgs.nixlore.dev>
In-Reply-To: <468293.patch.d8959c385c53@nixpkgs.nixlore.dev>
References: <468293@nixpkgs.nixlore.dev> <468293.patch.d8959c385c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468293#discussion_r2678398310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> @@ -172,7 +172,8 @@ let
>  
>            mkdir -p $out/share
>            # move files in $out like LICENSE.txt
> -          find $out/ -maxdepth 1 -type f -exec mv {} $out/share \;
> +          # NOTE: The `release` file must be located at $JAVA_HOME/release
> +          find $out/ -maxdepth 1 -type f ! -name release -exec mv {} $out/share \;

```suggestion
          find $out/ -mindepth 1 -maxdepth 1 -type f -exec mv {} $out/share \;
```
Does this work?
