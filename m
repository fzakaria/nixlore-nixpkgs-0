From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davmail: Build from source with `ant`
Date: Wed, 12 Nov 2025 13:01:21 +0000
Message-ID: <452371.rc2518223915@nixpkgs.nixlore.dev>
In-Reply-To: <452371.patch.03efe65029f6@nixpkgs.nixlore.dev>
References: <452371@nixpkgs.nixlore.dev> <452371.patch.03efe65029f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452371#discussion_r2518223915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix
> @@ -17,34 +17,41 @@
> [...]
> +    hash = "sha256-dj+7e0b8GcyoDzEWGG1SEMijqRBo1IJUFtgxkt9XNRU=";
>    };
>  
> -  postPatch = ''
> +  buildPhase = ''
> +    ant compile prepare-dist
> +    cp -Rv dist/{lib,davmail{,.jar}} .
>      sed -i -e '/^JAVA_OPTS/d' davmail

```suggestion
    runHook preBuild

    ant compile prepare-dist
    cp -Rv dist/{lib,davmail{,.jar}} .
    sed -i -e '/^JAVA_OPTS/d' davmail

    runHook postBuild
```
