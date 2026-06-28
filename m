From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrocket: 23.09 -> 24.12
Date: Sun, 28 Jun 2026 23:20:45 +0000
Message-ID: <534150.rc3488697532@nixpkgs.nixlore.dev>
In-Reply-To: <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
References: <534150@nixpkgs.nixlore.dev> <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534150#discussion_r3488697532
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix
> @@ -2,58 +2,66 @@
> [...]
>      fetchSubmodules = true;
>    };
>  
> +  # The mithCache update script expects core dep to be build before it pulls swing first so we place a dunny jar file
> +  # jogamp handles traffic and may fallback to HTTP, we substute in a arg that will allow that
> +  postPatch = ''
> +    # atisfy the ExtraJavaModuleInfoTransform plugin during gradle.fetchDeps
> +    # by generating dummy JAR files before Gradle resolves the classpath.

Just some spelling mistakes

```suggestion
  # The mithCache update script expects core dep to be built before it pulls swing first so we place a dummy jar file
  # jogamp handles traffic and may fallback to HTTP, we substitute in a arg that will allow that
  postPatch = ''
    # (what is this word, satisfy?) the ExtraJavaModuleInfoTransform plugin during gradle.fetchDeps
    # by generating dummy JAR files before Gradle resolves the classpath.
```

I have not looked at the other changes yet
