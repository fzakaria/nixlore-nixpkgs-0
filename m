From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpiplay: fix build with cmake4
Date: Fri, 24 Oct 2025 04:06:47 +0000
Message-ID: <455120.patch.e0445679b440@nixpkgs.nixlore.dev>
In-Reply-To: <455120@nixpkgs.nixlore.dev>
References: <455120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455120/commits/e0445679b4407d82f3f5aca108221e960c33bb19
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpiplay/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/rp/rpiplay/package.nix b/pkgs/by-name/rp/rpiplay/package.nix
index d12cda394593..9080106042e9 100644
--- a/pkgs/by-name/rp/rpiplay/package.nix
+++ b/pkgs/by-name/rp/rpiplay/package.nix
@@ -52,6 +52,11 @@ stdenv.mkDerivation {
     gst_all_1.gst-plugins-ugly
   ];
 
+  postPatch = ''
+    substituteInPlace {lib/playfair/,lib/llhttp/,lib/,renderers/,./}CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.4.1)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/FD-/RPiPlay";
