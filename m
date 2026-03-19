From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] davmail: Revert "fix: temp zulu davmail"
Date: Thu, 19 Mar 2026 21:58:27 +0000
Message-ID: <501349.rc2962924857@nixpkgs.nixlore.dev>
In-Reply-To: <501349.patch.61dd16da9af2@nixpkgs.nixlore.dev>
References: <501349@nixpkgs.nixlore.dev> <501349.patch.61dd16da9af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501349#discussion_r2962924857
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix
> @@ -12,11 +12,13 @@
> [...]
> +  zulu,
>    preferGtk3 ? true,
> +  preferZulu ? false,
>  }:
>  
>  let
> -  jre' = jdk.override { enableJavaFX = true; };
> +  jre' = (if preferZulu then zulu else jdk).override { enableJavaFX = true; };

Have you tested to see if using Zulu JDK makes any difference to the running on the package? I noted no differences in my testing locally, so I'm not this change is necessary.
