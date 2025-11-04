From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Tue, 04 Nov 2025 23:29:31 +0000
Message-ID: <458083.c3488370398@nixpkgs.nixlore.dev>
In-Reply-To: <458083@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#issuecomment-3488370398
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar nix build --rebuild -Lf. tuxguitar.passthru.mavenDeps is fixed

```diff
diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index 07d1326a0bfb..e75a35881211 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -148,8 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests.nixos = nixosTests.tuxguitar;
     swtArtifactId =
       "org.eclipse.swt."
-      + (if stdenv.hostPlatform.isDarwin then "cocoa.macosx" else "gtk.linux")
-      + stdenv.hostPlatform.parsed.cpu.name;
+      + (if stdenv.hostPlatform.isDarwin then "cocoa.macosx" else "gtk.linux");
 
     buildDir =
       "desktop/build-scripts/tuxguitar-"
@@ -255,9 +254,9 @@ stdenv.mkDerivation (finalAttrs: {
       outputHashAlgo = "sha256";
       outputHash =
         if stdenv.hostPlatform.isDarwin then
-          "sha256-+KGa+D+bHN/75FBKvh6+5nTQigQh7uCxVv+3o5VoT4w="
+          "sha256-8Oj6DP9bQ8M/U4JeeX3Q4s0cJqMdEAJfwyOwJLjjvio="
         else
-          "sha256-Pcxr3ab8kqTIs5bfcm4zGbva0evUYYiBr1vBwjWFMl4=";
+          "sha256-p0YVx0ZvFaJ9kWu9oIP+uxk4AWzcTAUgBPMsmgounkQ=";
     };
   };
 
```
