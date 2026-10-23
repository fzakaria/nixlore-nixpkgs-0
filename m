From: "acmdf" <233685277+acmdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrocket: fix openrocket 3d view
Date: Fri, 23 Oct 2026 13:49:57 +0000
Message-ID: <577876.patch.bd93274e508a@nixpkgs.nixlore.dev>
In-Reply-To: <577876@nixpkgs.nixlore.dev>
References: <577876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577876/commits/bd93274e508aa23c1855ef16f92dcac82c573b19
X-GitHub-Login: acmdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrocket/deps.json          | 58 -------------------
 pkgs/by-name/op/openrocket/package.nix        | 36 ++++++++----
 .../op/openrocket/use-nixpkgs-jogl.patch      | 39 +++++++++++++
 3 files changed, 63 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/op/openrocket/use-nixpkgs-jogl.patch

diff --git a/pkgs/by-name/op/openrocket/deps.json b/pkgs/by-name/op/openrocket/deps.json
index 30126c0246dd..386672d17a6d 100644
--- a/pkgs/by-name/op/openrocket/deps.json
+++ b/pkgs/by-name/op/openrocket/deps.json
@@ -8,60 +8,6 @@
    "pom": "sha256-lnHi4VqRQqT020HObQDo5tpbrkCqG6szudH2ufKb/KE="
   }
  },
- "https://jogamp.org/deployment/maven/org/jogamp": {
-  "gluegen#gluegen-rt-main/2.5.0": {
-   "jar": "sha256-zBFPTAspsv5NBqXHkxg4gURSoEzJeJ4nshqwXTVBwQc=",
-   "pom": "sha256-KDtSN+Uh/300IFXZw6Zy0FgglyLQgvPnVPZw3mVtghg="
-  },
-  "gluegen#gluegen-rt/2.5.0": {
-   "jar": "sha256-NiDBhTaoZx/LHFlddEjp0xImuCQRevakxtRcZX9Nq+M=",
-   "pom": "sha256-6S7gyRmGFTV50qfh5QJQaMLCSlNSc3L+Vrqk2ZCwGPM="
-  },
-  "gluegen#gluegen-rt/2.5.0/natives-android-aarch64": {
-   "jar": "sha256-NFx328LbuUpcVwOVNfPp1k0LTqFyVS1lvwiyJKadhKc="
-  },
-  "gluegen#gluegen-rt/2.5.0/natives-linux-aarch64": {
-   "jar": "sha256-GuQH+YQzcknnzZvx8eFjdzvgVSi1Vi7KBhvM9jSxDa8="
-  },
-  "gluegen#gluegen-rt/2.5.0/natives-linux-amd64": {
-   "jar": "sha256-bZmNDB8E8QOJS3aQSQhhJFBQY86oaoKJYZS7U8iLBAo="
-  },
-  "gluegen#gluegen-rt/2.5.0/natives-linux-armv6hf": {
-   "jar": "sha256-STL1+0J/TAal/QOzhUPqAhmVY8QX8HS1gTf6JWSlRN0="
-  },
-  "gluegen#gluegen-rt/2.5.0/natives-macosx-universal": {
-   "jar": "sha256-Pb1dBU8QjD+MDAcoHm40lLhbibDYs/D770v2xByiVOw="
-  },
-  "gluegen#gluegen-rt/2.5.0/natives-windows-amd64": {
-   "jar": "sha256-pPA54vqdYWvp8mKE/9av5fribVIdIfKBJuXqoHP4pDg="
-  },
-  "jogl#jogl-all-main/2.5.0": {
-   "jar": "sha256-zBFPTAspsv5NBqXHkxg4gURSoEzJeJ4nshqwXTVBwQc=",
-   "pom": "sha256-mGNBTE/Rxfbuq3A2Lhs626GUgWl3cZVqMlbtU4nR0kc="
-  },
-  "jogl#jogl-all/2.5.0": {
-   "jar": "sha256-JFcXzOq8omSiEKiZ+IOdR70Sf1D4CJLq0id92Jy80wE=",
-   "pom": "sha256-awhqLkYde3kRocFl/8veKrebAMVMNgzxkcoA9feE22o="
-  },
-  "jogl#jogl-all/2.5.0/natives-android-aarch64": {
-   "jar": "sha256-M4/4m89L/TTDJSOYA9o+BB4ZmPUNuGCYzVSJoXTwk7U="
-  },
-  "jogl#jogl-all/2.5.0/natives-linux-aarch64": {
-   "jar": "sha256-5LngFakf5SKdPVOEjii4ZwCpD6vY5f6FeW9rHUm0Jm4="
-  },
-  "jogl#jogl-all/2.5.0/natives-linux-amd64": {
-   "jar": "sha256-6XhQ8pDY5Eugf6BQDXoHH/REIJCZ8Dct89unB8uj3cE="
-  },
-  "jogl#jogl-all/2.5.0/natives-linux-armv6hf": {
-   "jar": "sha256-tQgMQid574BQpqAk7O+AW8rP1Vp9TU4/b8XXDinY+4s="
-  },
-  "jogl#jogl-all/2.5.0/natives-macosx-universal": {
-   "jar": "sha256-Ay5WFnRDqA+fRHf77vJV5ZmIxs1SN6FRuUi95Ly3yAw="
-  },
-  "jogl#jogl-all/2.5.0/natives-windows-amd64": {
-   "jar": "sha256-zgt1X2vA7u/ThlOectE+TY6W4fCGyiIvigLhEyADIUI="
-  }
- },
  "https://plugins.gradle.org/m2": {
   "com/adarshr#gradle-test-logger-plugin/3.2.0": {
    "jar": "sha256-LW0Bksjs90nVxLHkUz/P2WXrsuteW9G+6qpLEJYdldg=",
@@ -223,10 +169,6 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "antlr#antlr/2.7.7": {
-   "jar": "sha256-iPvaS5Ellrn1bo4S5YDMlUus+1F3bs/d0+GPwc9W3Ew=",
-   "pom": "sha256-EA95O6J/i05CBO20YXHr825U4PlM/AJSf+oHoLsfzrc="
-  },
   "aopalliance#aopalliance/1.0": {
    "jar": "sha256-Ct3sZw/tzT8RPFyAkdeDKA0j9146y4QbYanNsHk3agg=",
    "pom": "sha256-JugjMBV9a4RLZ6gGSUXiBlgedyl3GD4+Mf7GBYqppZs="
diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix
index 8eab01c9648c..1ab514987fea 100644
--- a/pkgs/by-name/op/openrocket/package.nix
+++ b/pkgs/by-name/op/openrocket/package.nix
@@ -5,6 +5,10 @@
   jdk17,
   makeWrapper,
   gradle,
+  libxxf86vm,
+  libGL,
+  jogl,
+  replaceVars,
 }:
 
 let
@@ -23,6 +27,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    (replaceVars ./use-nixpkgs-jogl.patch {
+      inherit jogl;
+    })
+  ];
+
   # The mitmCache update script expects core dependency to be built before it pulls the swing dependency
   # first so we place a dummy jar file, jogamp repositories may fallback to HTTP, we substitute in an arg that allows the fallback
   postPatch = ''
@@ -38,8 +48,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     # patch the jogamp repository to allow HTTP fallback redirects
     substituteInPlace build.gradle \
-      --replace-fail 'url "https://jogamp.org/deployment/maven/"' \
-      'url "https://www.jogamp.org/deployment/maven/"; allowInsecureProtocol = true'
+      --replace-fail 'url = "https://jogamp.org/deployment/maven/"' \
+      'url = "https://jogamp.org/deployment/maven/"; allowInsecureProtocol = true'
   '';
 
   nativeBuildInputs = [
@@ -52,6 +62,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     pkg = finalAttrs.finalPackage;
     data = ./deps.json;
   };
+  gradleFlags = [ "-Dfile.encoding=utf-8" ];
+
+  # Needed to run gradle on darwin
+  __darwinAllowLocalNetworking = true;
 
   doCheck = true;
 
@@ -64,7 +78,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -Dm644 build/libs/OpenRocket-${finalAttrs.version}.jar -t $out/share/openrocket
 
     makeWrapper ${lib.getExe jdk} $out/bin/openrocket \
-        --add-flags "-jar $out/share/openrocket/OpenRocket-${finalAttrs.version}.jar"
+        --add-flags "-jar $out/share/openrocket/OpenRocket-${finalAttrs.version}.jar" \
+        --prefix LD_LIBRARY_PATH : "${
+          lib.makeLibraryPath [
+            libxxf86vm
+            libGL
+          ]
+        }"
 
     runHook postInstall
   '';
@@ -76,15 +96,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     mainProgram = "openrocket";
     maintainers = with lib.maintainers; [ tomasajt ];
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-      "aarch64-linux"
-      "armv7l-linux"
-      "armv6l-linux"
-      "powerpc64le-linux"
-      "riscv64-linux"
-    ];
+    platforms = jdk.meta.platforms;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode
diff --git a/pkgs/by-name/op/openrocket/use-nixpkgs-jogl.patch b/pkgs/by-name/op/openrocket/use-nixpkgs-jogl.patch
new file mode 100644
index 000000000000..1f26bcd8f6dc
--- /dev/null
+++ b/pkgs/by-name/op/openrocket/use-nixpkgs-jogl.patch
@@ -0,0 +1,39 @@
+diff --git a/swing/build.gradle b/swing/build.gradle
+index 46dee6479..e18bbe7eb 100644
+--- a/swing/build.gradle
++++ b/swing/build.gradle
+@@ -41,11 +41,11 @@ extraJavaModuleInfo {
+     automaticModule('slf4j-api-1.7.25.jar', 'org.slf4j.api')
+     automaticModule('slf4j-api-1.7.32.jar', 'org.slf4j.api')
+     automaticModule('versioncompare-1.5.0.jar', 'versioncompare')
+-    module('gluegen-rt-2.5.0.jar', 'org.jogamp.gluegen.rt', '2.5.0') {
++    module('gluegen-rt.jar', 'org.jogamp.gluegen.rt', '2.5.0') {
+         requires('java.desktop')
+         exportAllPackages()
+     }
+-    module('jogl-all-2.5.0.jar', 'org.jogamp.jogl.all', '2.5.0') {
++    module('jogl-all.jar', 'org.jogamp.jogl.all', '2.5.0') {
+         requires('java.desktop')
+         requires('org.jogamp.gluegen.rt')
+         exportAllPackages()
+@@ -88,8 +88,18 @@ dependencies {
+     implementation group: 'ch.qos.logback', name: 'logback-core', version: '1.5.0'
+     implementation group: 'ch.qos.logback', name: 'logback-classic', version: '1.5.0'
+ 
+-    implementation group: 'org.jogamp.gluegen', name: 'gluegen-rt-main', version:'2.5.0'
+-    implementation group: 'org.jogamp.jogl', name: 'jogl-all-main', version: '2.5.0'
++    implementation(fileTree("@jogl@/share/java") {
++        include("gluegen-rt.jar")
++        include("jogl-all.jar")
++        
++        if (System.getProperty("os.name").toLowerCase().contains("linux")) {
++            def arch = System.getProperty("os.arch")
++            def classifier = arch == "aarch64" ? "linux-aarch64" : "linux-amd64"
++
++            include("gluegen-rt-natives-${classifier}.jar")
++            include("jogl-all-natives-${classifier}.jar")
++        }
++    })
+ 
+     testImplementation group: 'ch.qos.logback', name: 'logback-classic', version: '1.5.0'
+ }
