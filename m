From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] agda: parameterize agda infrastructure by Agda executable name
Date: Wed, 22 Oct 2025 15:37:44 +0000
Message-ID: <452961.rc2452526223@nixpkgs.nixlore.dev>
In-Reply-To: <452961.patch.55ac814fa917@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev> <452961.patch.55ac814fa917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961#discussion_r2452526223
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -45,7 +45,7 @@ let
>      }:
>      let
>        libraryFile = mkLibraryFile pkgs;
> -      pname = "agdaWithPackages";
> +      pname = "${Agda.meta.mainProgram}" + "WithPackages";

Is this actually required? It can also be done with one string, rather than concatenation.

```suggestion
      pname = "${Agda.meta.mainProgram}WithPackages";
```
