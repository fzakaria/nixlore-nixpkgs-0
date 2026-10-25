From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiontfy: use finalAttrs
Date: Sun, 25 Oct 2026 15:59:45 +0000
Message-ID: <578865.patch.d9039f70ada3@nixpkgs.nixlore.dev>
In-Reply-To: <578865@nixpkgs.nixlore.dev>
References: <578865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578865/commits/d9039f70ada3091f832642432e6f0ad228353269
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiontfy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiontfy/default.nix b/pkgs/development/python-modules/aiontfy/default.nix
index a1cfc292ceb2..0217397066dd 100644
--- a/pkgs/development/python-modules/aiontfy/default.nix
+++ b/pkgs/development/python-modules/aiontfy/default.nix
@@ -12,7 +12,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiontfy";
   version = "0.8.6";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "aiontfy";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-r+VSw/EXkfFyZuiChQQrqAU1hmlfvZLzxdcJvqdfruI=";
   };
 
@@ -44,10 +44,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/tr4nt0r/aiontfy/releases/tag/${src.tag}";
+    changelog = "https://github.com/tr4nt0r/aiontfy/releases/tag/${finalAttrs.src.tag}";
     description = "Async ntfy client library";
     homepage = "https://github.com/tr4nt0r/aiontfy";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
