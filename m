From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/40] glucose: move to by-name
Date: Thu, 21 Aug 2025 16:51:42 +0000
Message-ID: <435614.patch.b4eed221114b@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/b4eed221114b54cb7f81f75ee2bf51eca071a66e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/glucose/default.nix         | 52 -------------------
 pkgs/by-name/gl/glucose/package.nix           | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 53 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/glucose/default.nix
 create mode 100644 pkgs/by-name/gl/glucose/package.nix

diff --git a/pkgs/applications/science/logic/glucose/default.nix b/pkgs/applications/science/logic/glucose/default.nix
deleted file mode 100644
index 4672bfc84809..000000000000
--- a/pkgs/applications/science/logic/glucose/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-  zlib,
-  enableUnfree ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "glucose" + lib.optionalString enableUnfree "-syrup";
-  version = "4.2.1";
-
-  src = fetchurl {
-    url = "https://www.labri.fr/perso/lsimon/downloads/softwares/glucose-${version}.zip";
-    hash = "sha256-J0J9EKC/4cCiZr/y4lz+Hm7OcmJmMIIWzQ+4c+KhqXg=";
-  };
-
-  sourceRoot = "glucose-${version}/sources/${if enableUnfree then "parallel" else "simp"}";
-
-  postPatch = ''
-    substituteInPlace Main.cc \
-      --replace "defined(__linux__)" "defined(__linux__) && defined(__x86_64__)"
-  '';
-
-  nativeBuildInputs = [ unzip ];
-
-  buildInputs = [ zlib ];
-
-  makeFlags = [ "r" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm0755 ${pname}_release $out/bin/${pname}
-    mkdir -p "$out/share/doc/${pname}-${version}/"
-    install -Dm0755 ../{LICEN?E,README*,Changelog*} "$out/share/doc/${pname}-${version}/"
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Modern, parallel SAT solver (${
-      if enableUnfree then "parallel" else "sequential"
-    } version)";
-    mainProgram = "glucose";
-    homepage = "https://www.labri.fr/perso/lsimon/research/glucose/";
-    license = if enableUnfree then licenses.unfreeRedistributable else licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/by-name/gl/glucose/package.nix b/pkgs/by-name/gl/glucose/package.nix
new file mode 100644
index 000000000000..4672bfc84809
--- /dev/null
+++ b/pkgs/by-name/gl/glucose/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  zlib,
+  enableUnfree ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "glucose" + lib.optionalString enableUnfree "-syrup";
+  version = "4.2.1";
+
+  src = fetchurl {
+    url = "https://www.labri.fr/perso/lsimon/downloads/softwares/glucose-${version}.zip";
+    hash = "sha256-J0J9EKC/4cCiZr/y4lz+Hm7OcmJmMIIWzQ+4c+KhqXg=";
+  };
+
+  sourceRoot = "glucose-${version}/sources/${if enableUnfree then "parallel" else "simp"}";
+
+  postPatch = ''
+    substituteInPlace Main.cc \
+      --replace "defined(__linux__)" "defined(__linux__) && defined(__x86_64__)"
+  '';
+
+  nativeBuildInputs = [ unzip ];
+
+  buildInputs = [ zlib ];
+
+  makeFlags = [ "r" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm0755 ${pname}_release $out/bin/${pname}
+    mkdir -p "$out/share/doc/${pname}-${version}/"
+    install -Dm0755 ../{LICEN?E,README*,Changelog*} "$out/share/doc/${pname}-${version}/"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Modern, parallel SAT solver (${
+      if enableUnfree then "parallel" else "sequential"
+    } version)";
+    mainProgram = "glucose";
+    homepage = "https://www.labri.fr/perso/lsimon/research/glucose/";
+    license = if enableUnfree then licenses.unfreeRedistributable else licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1efd523c152a..520e813e9b0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15051,8 +15051,7 @@ with pkgs;
 
   giac-with-xcas = giac.override { enableGUI = true; };
 
-  glucose = callPackage ../applications/science/logic/glucose { };
-  glucose-syrup = callPackage ../applications/science/logic/glucose {
+  glucose-syrup = glucose.override {
     enableUnfree = true;
   };
 
