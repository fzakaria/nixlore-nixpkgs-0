From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: fix NXF_OPTS wrapper to expand $USER at runtime
Date: Tue, 03 Mar 2026 12:12:11 +0000
Message-ID: <496139.rc2877909362@nixpkgs.nixlore.dev>
In-Reply-To: <496139.rc2877093587@nixpkgs.nixlore.dev>
References: <496139@nixpkgs.nixlore.dev> <496139.rc2877093587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496139#discussion_r2877909362
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
> @@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
>          ]
>        } \
>        --set JAVA_HOME ${openjdk.home} \
> -      --set NXF_OPTS "-Duser.name=\''${USER}"
> +      --run 'export NXF_OPTS="-Duser.name=''$USER''${NXF_OPTS:+ ''$NXF_OPTS}"'

Thanks for the review! Added a comment above postFixup explaining the rationale.

Regarding the `${NXF_OPTS:-}` simplification — I'd prefer to keep `${NXF_OPTS:+ $NXF_OPTS}` because `${NXF_OPTS:-}` unconditionally inserts a trailing space when NXF_OPTS is unset:
```
# ${NXF_OPTS:-}  (NXF_OPTS unset)
-Duser.name=seungwon •   <- trailing space

# ${NXF_OPTS:+ $NXF_OPTS}  (NXF_OPTS unset)
-Duser.name=seungwon      <- clean
```
The ${VAR:+ ...} pattern is also more common in nixpkgs --run usage (e.g. wemeet,  ld-preload).
