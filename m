From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fantasy-map-generator: init at 1.154.0
Date: Fri, 18 Sep 2026 09:46:04 +0000
Message-ID: <561835.rc4045628843@nixpkgs.nixlore.dev>
In-Reply-To: <561835.patch.bfe226d1ba1d@nixpkgs.nixlore.dev>
References: <561835@nixpkgs.nixlore.dev> <561835.patch.bfe226d1ba1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561835#discussion_r4045628843
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fantasy-map-generator/package.nix b/pkgs/by-name/fa/fantasy-map-generator/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  # typechecks and bundles the main and renderer processes into dist-electron/,
> +  # stopping short of electron-builder, which would download prebuilt binaries
> +  buildPhase = ''
> +    runHook preBuild
> +    npm run electron build
> +    runHook postBuild
> +  '';

```suggestion
  __structuredAttrs = true;
  
  nativeBuildInputs = [
    copyDesktopItems
    makeWrapper
  ];
  
 npmBuildScript = "electron";
 npmBuildFlags = [ "build" ];
```

buildNpmPackage already sets `strictDeps`
