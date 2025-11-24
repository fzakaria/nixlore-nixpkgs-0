From: "Safenein" <safenein@cavernum.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zuban: 0.1.0 -> 0.3.0 and typeshed fix
Date: Mon, 24 Nov 2025 10:46:52 +0000
Message-ID: <464530.patch.868af2fdcb0f@nixpkgs.nixlore.dev>
In-Reply-To: <464530@nixpkgs.nixlore.dev>
References: <464530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464530/commits/868af2fdcb0fd68a9508fd043aa83fe805d7c755
X-GitHub-Login: Safenein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapping is no longer necessary, and so is removed.
thanks to bew and mirkolenz and #16 (zubanls/zuban).

Signed-off-by: Safenein <safenein@cavernum.ovh>
---
 pkgs/by-name/zu/zuban/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zu/zuban/package.nix b/pkgs/by-name/zu/zuban/package.nix
index f072b38cec86..171b5ae32757 100644
--- a/pkgs/by-name/zu/zuban/package.nix
+++ b/pkgs/by-name/zu/zuban/package.nix
@@ -4,22 +4,29 @@
   rustPlatform,
   versionCheckHook,
   nix-update-script,
+  python3,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zuban";
 
-  version = "0.1.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "zubanls";
     repo = "zuban";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nSQf3I9O5TP1V8kwJrcBRREqS/47UlILx3IZMmt5ljQ=";
+    hash = "sha256-LHIrIO9ew5iXgem9W7QkPGic8XH6fQymLrbvQbmkB0M=";
+    fetchSubmodules = true;
   };
 
+  postInstall = ''
+    mkdir -p $out/${python3.sitePackages}/zuban
+    cp -r third_party $out/${python3.sitePackages}/zuban/
+  '';
+
   buildAndTestSubdir = "crates/zuban";
 
-  cargoHash = "sha256-Q09ZUBVa52fXIKiL6aC9VZB+4Rt/hI045CIjb/t3Xyg=";
+  cargoHash = "sha256-y3lqa+WWY8+KG59DzGdpiBLMybeqeN1fMAUMFidHX3Q=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
