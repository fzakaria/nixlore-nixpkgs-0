From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tinyxml-2: build as shared
Date: Sat, 11 Oct 2025 12:09:38 +0000
Message-ID: <450977.patch.21ea5e570210@nixpkgs.nixlore.dev>
In-Reply-To: <450977@nixpkgs.nixlore.dev>
References: <450977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450977/commits/21ea5e57021077bad216f75cc558d0979e8ac0eb
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyxml-2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ti/tinyxml-2/package.nix b/pkgs/by-name/ti/tinyxml-2/package.nix
index 5206b1bac7da..5445237a4511 100644
--- a/pkgs/by-name/ti/tinyxml-2/package.nix
+++ b/pkgs/by-name/ti/tinyxml-2/package.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
     # the cmake package does not handle absolute CMAKE_INSTALL_INCLUDEDIR
     # correctly (setting it to an absolute path causes include files to go to
     # $out/$out/include, because the absolute path is interpreted with root at
