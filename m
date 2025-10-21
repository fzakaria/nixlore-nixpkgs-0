From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librepcb: fix build with cmake4
Date: Tue, 21 Oct 2025 22:17:06 +0000
Message-ID: <454370.patch.e6225a8eb3c2@nixpkgs.nixlore.dev>
In-Reply-To: <454370@nixpkgs.nixlore.dev>
References: <454370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454370/commits/e6225a8eb3c2e8cc3f08155d6a7be7b9cb01f609
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/librepcb/default.nix             | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
index 34abc1d75534..4beee81b114d 100644
--- a/pkgs/applications/science/electronics/librepcb/default.nix
+++ b/pkgs/applications/science/electronics/librepcb/default.nix
@@ -48,6 +48,15 @@ stdenv.mkDerivation rec {
 
   cargoRoot = "libs/librepcb/rust-core";
 
+  postPatch = ''
+    substituteInPlace libs/muparser/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 3.1.0)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace libs/type_safe{/,/external/debug_assert/}CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace libs/googletest{/,/googlemock/,/googletest/}CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.2)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     description = "Free EDA software to develop printed circuit boards";
     homepage = "https://librepcb.org/";
