From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zf: 0.10.3 -> 0.10.4
Date: Fri, 19 Jun 2026 09:32:31 +0000
Message-ID: <533241.patch.fef4d9e8b997@nixpkgs.nixlore.dev>
In-Reply-To: <533241@nixpkgs.nixlore.dev>
References: <533241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533241/commits/fef4d9e8b9971caa5babfaf7117d357fcdeb0c7f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zf/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zf/zf/package.nix b/pkgs/by-name/zf/zf/package.nix
index 2b235464a26b..bcd5d0b5281c 100644
--- a/pkgs/by-name/zf/zf/package.nix
+++ b/pkgs/by-name/zf/zf/package.nix
@@ -10,14 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zf";
-  upstreamVersion = "0.10.3";
-  version = "${finalAttrs.upstreamVersion}-unstable-2025-10-14";
-  rev = "3c52637b7e937c5ae61fd679717da3e276765b23";
+  version = "0.10.4";
 
   src = fetchFromGitHub {
     owner = "natecraddock";
     repo = "zf";
-    rev = finalAttrs.rev;
+    tag = finalAttrs.version;
     hash = "sha256-BfAZILill3I/nBf1oWwol77N34Jcpm4hudC+XSeMgZY=";
   };
 
@@ -53,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
-    version = finalAttrs.upstreamVersion;
+    version = finalAttrs.version;
   };
 
   meta = {
