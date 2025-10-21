From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcxxrt: fix build issue with cmake 4
Date: Tue, 21 Oct 2025 02:05:48 +0000
Message-ID: <454063.patch.12509c3e736f@nixpkgs.nixlore.dev>
In-Reply-To: <454063@nixpkgs.nixlore.dev>
References: <454063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454063/commits/12509c3e736ffcb672ef39cbf0145f6b1bd16efe
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcxxrt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libcxxrt/default.nix b/pkgs/development/libraries/libcxxrt/default.nix
index e79779980e1d..d048102849ba 100644
--- a/pkgs/development/libraries/libcxxrt/default.nix
+++ b/pkgs/development/libraries/libcxxrt/default.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation {
     sha256 = "+oTjU/DgOEIwJebSVkSEt22mJSdeONozB8FfzEiESHU=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   outputs = [
