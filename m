From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minidsp: enable structuredAttrs
Date: Mon, 02 Nov 2026 23:06:26 +0000
Message-ID: <582454.patch.4d1f1868a5c1@nixpkgs.nixlore.dev>
In-Reply-To: <582454@nixpkgs.nixlore.dev>
References: <582454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582454/commits/4d1f1868a5c17eec269253392e5da58a296a7fa4
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minidsp/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minidsp/package.nix b/pkgs/by-name/mi/minidsp/package.nix
index ec4dd78ef847..e32ca7b17026 100644
--- a/pkgs/by-name/mi/minidsp/package.nix
+++ b/pkgs/by-name/mi/minidsp/package.nix
@@ -10,6 +10,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "minidsp";
   version = "0.1.12";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mrene";
     repo = "minidsp-rs";
@@ -19,7 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-JIm0XcgqXGPXlkQ1rhG5D38bQkQT9K44F71ZaCT2g8o=";
 
-  cargoBuildFlags = [ "-p minidsp -p minidsp-daemon" ];
+  cargoBuildFlags = [
+    "--package=minidsp"
+    "--package=minidsp-daemon"
+  ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libusb1 ];
 
