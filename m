From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sparrow: 2.4.2 -> 2.5.3, fix native library loading, fix cross compilation
Date: Mon, 10 Aug 2026 20:18:31 +0000
Message-ID: <549066.rc3753046010@nixpkgs.nixlore.dev>
In-Reply-To: <549066.patch.ffb4cf8a1a8b@nixpkgs.nixlore.dev>
References: <549066@nixpkgs.nixlore.dev> <549066.patch.ffb4cf8a1a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549066#discussion_r3753046010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
> @@ -281,6 +336,7 @@ stdenvNoCC.mkDerivation rec {
>      install -D -m 777 ${launcher} $out/bin/sparrow-desktop
>      substituteAllInPlace $out/bin/sparrow-desktop
>      substituteInPlace $out/bin/sparrow-desktop --subst-var-by jdkModules ${jdk-modules}
> +    substituteInPlace $out/bin/sparrow-desktop --subst-var-by nativeLibs ${sparrow-modules}/native-libs

```suggestion
    substituteInPlace $out/bin/sparrow-desktop \
      --subst-var-by jdkModules ${jdk-modules} \
      --subst-var-by nativeLibs ${sparrow-modules}/native-libs
```
