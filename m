From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.leanclient: 0.12.0 -> 0.13.2
Date: Thu, 10 Sep 2026 19:42:01 +0000
Message-ID: <561984.patch.cc91db2cddde@nixpkgs.nixlore.dev>
In-Reply-To: <561984@nixpkgs.nixlore.dev>
References: <561984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561984/commits/cc91db2cddde586638b72117e903444393ccfdc3
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.13.2 adds a runtime dependency on watchfiles, imported at
leanclient/aio/client.py:40, so the bump does not build without it.
---
 pkgs/development/python-modules/leanclient/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/leanclient/default.nix b/pkgs/development/python-modules/leanclient/default.nix
index 2ab16fd05b88..9c858723dadb 100644
--- a/pkgs/development/python-modules/leanclient/default.nix
+++ b/pkgs/development/python-modules/leanclient/default.nix
@@ -10,18 +10,19 @@
   orjson,
   psutil,
   tqdm,
+  watchfiles,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "leanclient";
-  version = "0.12.0";
+  version = "0.13.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oOo0oOo";
     repo = "leanclient";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h90AMErcwdmHfIBgFerFEaUwjfRkJMl1iesXjtEpdlA=";
+    hash = "sha256-CFMOMQ0Ar5+zwTOAm8XG15gsytdrKto8RSA5H0Ms7u0=";
   };
 
   build-system = [ hatchling ];
@@ -30,6 +31,7 @@ buildPythonPackage (finalAttrs: {
     orjson
     psutil
     tqdm
+    watchfiles
   ];
 
   # Tests require a real Lean toolchain
@@ -40,6 +42,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python client for the Lean theorem prover LSP";
     homepage = "https://github.com/oOo0oOo/leanclient";
+    changelog = "https://github.com/oOo0oOo/leanclient/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ remix7531 ];
   };
