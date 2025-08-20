From: "Patrick Louis" <patrick.louis@linked-planet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add p-louis
Date: Wed, 20 Aug 2025 04:42:34 +0000
Message-ID: <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
In-Reply-To: <435169@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169/commits/8713d58358e2bf1d5b773ae64565436f74cad136
X-GitHub-Login: p-louis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kotlin-lsp: removed unneccessary ls from installPhase

The `ls -la` in question was only used in building this package and is
no longer required.

kotlin-lsp: correct license

Originally had a als20 instead of asl20

kotlin-lsp: removed unused buildInputs; add pre-/postInstall

kotlin-lsp: remove maven from binPath

kotlin-lsp: update to v261.13587.0

kotlin-lsp: add review suggestions
---
 maintainers/maintainer-list.nix        |   6 ++
 pkgs/by-name/ko/kotlin-lsp/package.nix | 110 ++++++++++++++++---------
 2 files changed, 77 insertions(+), 39 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 72b3c65a1928..dbd690eec60f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19297,6 +19297,12 @@
     githubId = 645664;
     name = "Philippe Hürlimann";
   };
+  p-louis = {
+    email = "patrick.louis@mailbox.org";
+    github = "p-louis";
+    githubId = 20523289;
+    name = "Patrick Louis";
+  };
   p-rintz = {
     email = "nix@rintz.net";
     github = "p-rintz";
diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
index 12ee1384398a..ed4904f08728 100644
--- a/pkgs/by-name/ko/kotlin-lsp/package.nix
+++ b/pkgs/by-name/ko/kotlin-lsp/package.nix
@@ -2,63 +2,95 @@
   lib,
   stdenv,
   fetchzip,
-  openjdk,
-  gradle,
-  makeWrapper,
-  maven,
+  autoPatchelfHook,
+  wayland,
+  libgcc,
+  libx11,
+  libxi,
+  freetype,
+  alsa-lib,
+  libxrender,
+  libxtst,
+  zlib,
 }:
+let
+  system = stdenv.hostPlatform.system;
+  platformSuffix =
+    {
+      "x86_64-linux" = "linux-x64";
+      "aarch64-linux" = "linux-aarch64";
+      "x86_64-darwin" = "macos-x64";
+      "aarch64-darwin" = "macos-aarch64";
+    }
+    .${system};
 
+  hash =
+    {
+      "x86_64-linux" = "sha256-EweSqy30NJuxvlJup78O+e+JOkzvUdb6DshqAy1j9jE=";
+      "aarch64-linux" = "sha256-MhHEYHBctaDH9JVkN/guDCG1if9Bip1aP3n+JkvHCvA=";
+      "x86_64-darwin" = "sha256-zMuUcahT1IiCT1NTrMCIzUNM0U6U3zaBkJtbGrzF7I8=";
+      "aarch64-darwin" = "sha256-zwlzVt3KYN0OXKr6sI9XSijXSbTImomSTGRGa+3zCK8=";
+    }
+    .${system};
+in
 stdenv.mkDerivation rec {
   pname = "kotlin-lsp";
-  version = "0.253.10629";
+  version = "261.13587.0";
+
   src = fetchzip {
+    inherit hash;
     stripRoot = false;
-    url = "https://download-cdn.jetbrains.com/kotlin-lsp/${version}/kotlin-${version}.zip";
-    hash = "sha256-LCLGo3Q8/4TYI7z50UdXAbtPNgzFYtmUY/kzo2JCln0=";
+    url = "https://download-cdn.jetbrains.com/kotlin-lsp/${version}/kotlin-lsp-${version}-${platformSuffix}.zip";
   };
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    freetype
+    libgcc.lib
+    libx11
+    libxi
+    libxrender
+    libxtst
+    wayland
+    zlib
+  ];
+
+  dontConfigure = true;
   dontBuild = true;
 
   installPhase = ''
-    mkdir -p $out/lib
-    mkdir -p $out/native
-    mkdir -p $out/bin
-    cp -r lib/* $out/lib
-    ls -la
-    cp -r native/* $out/native
-    chmod +x kotlin-lsp.sh
-    cp "kotlin-lsp.sh" "$out/kotlin-lsp.sh"
-    ln -s $out/kotlin-lsp.sh $out/bin/kotlin-lsp
-  '';
+    runHook preInstall
 
-  nativeBuildInputs = [
-    gradle
-    makeWrapper
-  ];
-  buildInputs = [
-    openjdk
-    gradle
-  ];
+    mkdir -p $out/bin $out/lib/kotlin-lsp
+    cp -r * $out/lib/kotlin-lsp
+    chmod +x $out/lib/kotlin-lsp/jre/bin/java
+    chmod +x $out/lib/kotlin-lsp/kotlin-lsp.sh
+    ln -s $out/lib/kotlin-lsp/kotlin-lsp.sh $out/bin/kotlin-lsp
 
-  postFixup = ''
-    wrapProgram "$out/bin/kotlin-lsp" --set JAVA_HOME ${openjdk} --prefix PATH : ${
-      lib.strings.makeBinPath [
-        openjdk
-        maven
-      ]
-    }
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/lib/kotlin-lsp/kotlin-lsp.sh \
+      --replace 'chmod +x "$LOCAL_JRE_PATH/bin/java"' '# chmod removed for NixOS'
   '';
 
   meta = {
-    description = "Kotlin LSP";
-    longDescription = ''
-      Official LSP implementation for Kotlin code completion, linting and more
-      for any editor/IDE'';
+    description = "LSP implementation for Kotlin code completion, linting";
     maintainers = with lib.maintainers; [ p-louis ];
     homepage = "https://github.com/Kotlin/kotlin-lsp";
-    changelog = "https://github.com/Kotlin/kotlin-lsp/blob/main/RELEASES.md";
-    license = lib.licenses.als20;
-    platforms = lib.platforms.unix;
+    changelog = "https://github.com/Kotlin/kotlin-lsp/blob/kotlin-lsp/v${version}/RELEASES.md";
+    license = lib.licenses.asl20;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
     mainProgram = "kotlin-lsp";
   };
