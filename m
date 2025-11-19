From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {swt,tuxguitar}: several small fixes
Date: Wed, 19 Nov 2025 11:15:37 +0000
Message-ID: <462254.rc2541563902@nixpkgs.nixlore.dev>
In-Reply-To: <462254.rc2541517669@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev> <462254.rc2541517669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254#discussion_r2541563902
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,257 @@
> [...]
> +        mkdir -p .m2/repository
> +
> +        # Copy SWT jar to a fixed location to avoid path dependencies
> +        cp ${swt}/jars/swt.jar swt-4.36.jar
> +
> +        # Install SWT jar from fixed location
> +        mvn install:install-file \
> +          -Dfile=$(pwd)/swt-4.36.jar \

Hmm I see. And what exactly did you mean by "avoid path dependencies"? This didn't fail:

```diff
diff --git i/pkgs/by-name/tu/tuxguitar/package.nix w/pkgs/by-name/tu/tuxguitar/package.nix
index 0fa30acebf21..64de48130abf 100644
--- i/pkgs/by-name/tu/tuxguitar/package.nix
+++ w/pkgs/by-name/tu/tuxguitar/package.nix
@@ -205,12 +205,9 @@ stdenv.mkDerivation (finalAttrs: {
         # Use a temporary local repository
         mkdir -p .m2/repository
 
-        # Copy SWT jar to a fixed location to avoid path dependencies
-        cp ${swt}/jars/swt.jar swt-4.36.jar
-
         # Install SWT jar from fixed location
         mvn install:install-file \
-          -Dfile=$(pwd)/swt-4.36.jar \
+          -Dfile=${swt}/jars/swt.jar \
           -DgroupId=org.eclipse.swt \
           -DartifactId=${finalAttrs.finalPackage.passthru.swtArtifactId} \
           -Dpackaging=jar \
```

But it produced a different hash:

```
            got:    sha256-qSZ/8fEbLyED90VO0c6jNeL0CJhWVr3ny1Kq5BFnYYo=
```

With an omitted version in the path:

```diff
diff --git i/pkgs/by-name/tu/tuxguitar/package.nix w/pkgs/by-name/tu/tuxguitar/package.nix
index 0fa30acebf21..5e8ae7b10ea4 100644
--- i/pkgs/by-name/tu/tuxguitar/package.nix
+++ w/pkgs/by-name/tu/tuxguitar/package.nix
@@ -206,11 +206,11 @@ stdenv.mkDerivation (finalAttrs: {
         mkdir -p .m2/repository
 
         # Copy SWT jar to a fixed location to avoid path dependencies
-        cp ${swt}/jars/swt.jar swt-4.36.jar
+        cp ${swt}/jars/swt.jar swt.jar
 
         # Install SWT jar from fixed location
         mvn install:install-file \
-          -Dfile=$(pwd)/swt-4.36.jar \
+          -Dfile=$(pwd)/swt.jar \
           -DgroupId=org.eclipse.swt \
           -DartifactId=${finalAttrs.finalPackage.passthru.swtArtifactId} \
           -Dpackaging=jar \
```

I got the same hash as before:

```
            got:    sha256-qSZ/8fEbLyED90VO0c6jNeL0CJhWVr3ny1Kq5BFnYYo=
```

So maybe you have an idea what will be best to do.
