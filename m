From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/69] python3Packages.ixia: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:06 +0000
Message-ID: <476981.patch.9bd32501cf43@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/9bd32501cf43ace4d937362eab04119ef26e2923
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ixia/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ixia/default.nix b/pkgs/development/python-modules/ixia/default.nix
index 0e0493f91958..7d269190b908 100644
--- a/pkgs/development/python-modules/ixia/default.nix
+++ b/pkgs/development/python-modules/ixia/default.nix
@@ -6,7 +6,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ixia";
   version = "2.0.0";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "trag1c";
     repo = "ixia";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-8STtLL63V+XnDqDNZOx7X9mkjUu176SSyQOL55LXFz0=";
   };
 
@@ -24,10 +24,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "ixia" ];
 
   meta = {
-    changelog = "https://github.com/trag1c/ixia/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/trag1c/ixia/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Connecting secrets' security with random's versatility";
     license = lib.licenses.mit;
     homepage = "https://trag1c.github.io/ixia";
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
-}
+})
