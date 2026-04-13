From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib2geom: enable strictDeps
Date: Mon, 13 Apr 2026 11:35:37 +0000
Message-ID: <509529.patch.227053736e8a@nixpkgs.nixlore.dev>
In-Reply-To: <509529@nixpkgs.nixlore.dev>
References: <509529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509529/commits/227053736e8a45bac6b69aa0480d5e810b7c62e3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib2geom/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lib2geom/package.nix b/pkgs/by-name/li/lib2geom/package.nix
index 6bd3333901fe..54232c52b488 100644
--- a/pkgs/by-name/li/lib2geom/package.nix
+++ b/pkgs/by-name/li/lib2geom/package.nix
@@ -46,11 +46,16 @@ stdenv.mkDerivation (finalAttrs: {
     double-conversion
   ];
 
-  nativeCheckInputs = [
+  checkInputs = [
     gtest
+  ];
+
+  nativeCheckInputs = [
     ctestCheckHook
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-D2GEOM_BUILD_SHARED=ON"
     # For cross compilation.
