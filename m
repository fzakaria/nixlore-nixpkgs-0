From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: fix NXF_OPTS wrapper to expand $USER at runtime
Date: Tue, 03 Mar 2026 09:24:16 +0000
Message-ID: <496139.rc2877093587@nixpkgs.nixlore.dev>
In-Reply-To: <496139.patch.8f4338bd6781@nixpkgs.nixlore.dev>
References: <496139@nixpkgs.nixlore.dev> <496139.patch.8f4338bd6781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496139#discussion_r2877093587
X-GitHub-Login: rollf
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

Thanks for looking into this. I think it would be good to add a short comment here one why the user name is forwarded. Furthermore, I assume you want to prepend the name to the (possibly) existing NXF_OPTS. Can't we simplify this to:
```suggestion
      --run 'export NXF_OPTS="-Duser.name=''$USER ''${NXF_OPTS:-}"'
```
(This adds a useless white space if NXF_OPTS is not set but allows to do less escaping.)
