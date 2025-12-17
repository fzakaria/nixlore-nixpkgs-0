From: "Akos Miklos" <me@miklosakos.hu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eiskaltdcpp: fix build by adding minimum version policy to cmakeFlags
Date: Wed, 17 Dec 2025 02:05:53 +0000
Message-ID: <471534.patch.c18679f10053@nixpkgs.nixlore.dev>
In-Reply-To: <471534@nixpkgs.nixlore.dev>
References: <471534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471534/commits/c18679f100536a553bb8a17bc38e1cea0ecb2684
X-GitHub-Login: miklosakos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix EiskaltDC++ compilation from nixpkgs by adding
-DCMAKE_POLICY_VERSION_MINIMUM=3.5
---
 .../networking/p2p/eiskaltdcpp/default.nix            | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix b/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix
index 9dad2f63d9d9..60601ed56092 100644
--- a/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix
+++ b/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix
@@ -66,6 +66,17 @@ mkDerivation rec {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 2.6.3)" "cmake_minimum_required (VERSION 3.10)"
+    substituteInPlace {dcpp,dht,extra,}json/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 2.6)" "cmake_minimum_required (VERSION 3.10)"
+    substituteInPlace eiskaltdcpp-{cli,daemon}/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required (VERSION 3.10)"
+    substituteInPlace eiskaltdcpp-qt/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 2.8.11)" "cmake_minimum_required (VERSION 3.10)"
+  '';
+
   cmakeFlags = [
     "-DDBUS_NOTIFY=ON"
     "-DFREE_SPACE_BAR_C=ON"
