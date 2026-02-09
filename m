From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Check that mitmCache.updateScript is run from a valid location
Date: Mon, 09 Feb 2026 15:04:53 +0000
Message-ID: <486373.rc2783148253@nixpkgs.nixlore.dev>
In-Reply-To: <486373.patch.2b5643491d0d@nixpkgs.nixlore.dev>
References: <486373@nixpkgs.nixlore.dev> <486373.patch.2b5643491d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486373#discussion_r2783148253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
> @@ -101,6 +101,13 @@ lib.makeOverridable (
> [...]
>        }"
>  
> +      # Check that the parent directory exists before running more costly tasks
> +      if [ ! -d $(dirname "$outPath") ]
> +      then
> +        echo "Parent directory of $outPath does not exist"
> +        exit 1
> +      fi

```suggestion
      if [ ! -d $(dirname "$outPath") ]; then
        echo "Directory \"$(dirname "$outPath")\" does not exist, aborting as the next steps would fail anyway"
        exit 1
      fi
```
