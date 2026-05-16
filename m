From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.librt: {modernize, adopt}
Date: Sat, 16 May 2026 15:56:53 +0000
Message-ID: <520994.patch.884ef15fff3c@nixpkgs.nixlore.dev>
In-Reply-To: <520994@nixpkgs.nixlore.dev>
References: <520994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520994/commits/884ef15fff3c4fbcfe938e52b57c53807d8ebc70
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/librt/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/librt/default.nix b/pkgs/development/python-modules/librt/default.nix
index c1d9c899270e..f24619a09ddc 100644
--- a/pkgs/development/python-modules/librt/default.nix
+++ b/pkgs/development/python-modules/librt/default.nix
@@ -6,17 +6,22 @@
   mypy-extensions,
   python,
   pytest,
+  nix-update-script,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "librt";
   version = "0.11.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
   src = fetchFromGitHub {
     owner = "mypyc";
     repo = "librt";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-y9z1EdrZRiDtT8cxz/Ex/f6B/RfjnAXdGf7tM+77HGg=";
   };
 
@@ -45,10 +50,12 @@ buildPythonPackage rec {
     "librt.internal"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Mypyc runtime library";
     homepage = "https://github.com/mypyc/librt";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.jackr ];
   };
-}
+})
