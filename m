From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ctranslate2: fix CMake 4 compatibility
Date: Tue, 07 Oct 2025 10:38:03 +0000
Message-ID: <449460.patch.127236cb7260@nixpkgs.nixlore.dev>
In-Reply-To: <449460@nixpkgs.nixlore.dev>
References: <449460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449460/commits/127236cb72609a08798f365c2ecede786f19eafb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctranslate2/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
index c03e25a739ac..aaa3cbb13e27 100644
--- a/pkgs/by-name/ct/ctranslate2/package.nix
+++ b/pkgs/by-name/ct/ctranslate2/package.nix
@@ -38,6 +38,19 @@ stdenv'.mkDerivation (finalAttrs: {
     hash = "sha256-EM2kunqtxo0BTIzrEomfaRsdav7sx6QEOhjDtjjSoYY=";
   };
 
+  # Fix CMake 4 compatibility
+  postPatch = ''
+    substituteInPlace third_party/cpu_features/CMakeLists.txt \
+      --replace-fail \
+        'cmake_minimum_required(VERSION 3.0)' \
+        'cmake_minimum_required(VERSION 3.10)'
+
+    substituteInPlace third_party/ruy/third_party/cpuinfo/deps/clog/CMakeLists.txt \
+      --replace-fail \
+        'CMAKE_MINIMUM_REQUIRED(VERSION 3.1 FATAL_ERROR)' \
+        'CMAKE_MINIMUM_REQUIRED(VERSION 3.10 FATAL_ERROR)'
+  '';
+
   nativeBuildInputs = [
     cmake
   ]
