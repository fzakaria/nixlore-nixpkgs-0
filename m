From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] freqtweak: move to by-name/
Date: Sat, 14 Feb 2026 06:59:48 +0000
Message-ID: <490317.patch.b97b37bb796d@nixpkgs.nixlore.dev>
In-Reply-To: <490317@nixpkgs.nixlore.dev>
References: <490317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490317/commits/b97b37bb796d773f5ce0105c392e5525b4677237
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/freqtweak/default.nix | 53 ------------------
 pkgs/by-name/fr/freqtweak/package.nix         | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 54 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/audio/freqtweak/default.nix
 create mode 100644 pkgs/by-name/fr/freqtweak/package.nix

diff --git a/pkgs/applications/audio/freqtweak/default.nix b/pkgs/applications/audio/freqtweak/default.nix
deleted file mode 100644
index ba6d36c08884..000000000000
--- a/pkgs/applications/audio/freqtweak/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  pkg-config,
-  fftwFloat,
-  libjack2,
-  libsigcxx,
-  libxml2,
-  wxGTK,
-}:
-
-stdenv.mkDerivation {
-  pname = "freqtweak";
-  version = "unstable-2019-08-03";
-
-  src = fetchFromGitHub {
-    owner = "essej";
-    repo = "freqtweak";
-    rev = "d4205337558d36657a4ee6b3afb29358aa18c0fd";
-    sha256 = "10cq27mdgrrc54a40al9ahi0wqd0p2c1wxbdg518q8pzfxaxs5fi";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    pkg-config
-  ];
-  buildInputs = [
-    fftwFloat
-    libjack2
-    libsigcxx
-    libxml2
-    wxGTK
-  ];
-
-  preConfigure = ''
-    sh autogen.sh
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "http://essej.net/freqtweak/";
-    description = "Realtime audio frequency spectral manipulation";
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "freqtweak";
-  };
-}
diff --git a/pkgs/by-name/fr/freqtweak/package.nix b/pkgs/by-name/fr/freqtweak/package.nix
new file mode 100644
index 000000000000..cc2012671fe3
--- /dev/null
+++ b/pkgs/by-name/fr/freqtweak/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  pkg-config,
+  fftwFloat,
+  libjack2,
+  libsigcxx,
+  libxml2,
+  wxGTK32,
+
+}:
+
+stdenv.mkDerivation {
+  pname = "freqtweak";
+  version = "unstable-2019-08-03";
+
+  src = fetchFromGitHub {
+    owner = "essej";
+    repo = "freqtweak";
+    rev = "d4205337558d36657a4ee6b3afb29358aa18c0fd";
+    sha256 = "10cq27mdgrrc54a40al9ahi0wqd0p2c1wxbdg518q8pzfxaxs5fi";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    pkg-config
+  ];
+  buildInputs = [
+    fftwFloat
+    libjack2
+    libsigcxx
+    libxml2
+    wxGTK32
+  ];
+
+  preConfigure = ''
+    sh autogen.sh
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "http://essej.net/freqtweak/";
+    description = "Realtime audio frequency spectral manipulation";
+    maintainers = [ lib.maintainers.magnetophon ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "freqtweak";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1874ca661f63..12e1255cf57d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2368,10 +2368,6 @@ with pkgs;
     mkFranzDerivation = callPackage ../applications/networking/instant-messengers/franz/generic.nix { };
   };
 
-  freqtweak = callPackage ../applications/audio/freqtweak {
-    wxGTK = wxGTK32;
-  };
-
   frostwire-bin = callPackage ../applications/networking/p2p/frostwire/frostwire-bin.nix { };
 
   uniscribe = callPackage ../tools/text/uniscribe { };
