From: "Trolli Schmittlauch" <t.schmittlauch+nixos@orlives.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nitrokey-app2: 2.3.3 -> 2.3.5, fix pynitrokey compatibility
Date: Fri, 19 Sep 2025 21:31:49 +0000
Message-ID: <444448.patch.4d5e75510ead@nixpkgs.nixlore.dev>
In-Reply-To: <444448@nixpkgs.nixlore.dev>
References: <444448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444448/commits/4d5e75510ead859fe06fc654c49693d5a72ed80c
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nitrokey-app2 was using the wrong python3.nitrokey package, resulting in
https://github.com/Nitrokey/nitrokey-app2/issues/335

I have decided to raise the nitrokey-app2 version just far enough to get
a version compatible to nitrokey-0.3.x to stay at the same minor version
(avoid breaking changes in stable)
---
 pkgs/tools/security/nitrokey-app2/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
index a648aab3b7f0..eae613a715ec 100644
--- a/pkgs/tools/security/nitrokey-app2/default.nix
+++ b/pkgs/tools/security/nitrokey-app2/default.nix
@@ -11,7 +11,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "nitrokey-app2";
-  version = "2.3.3";
+  version = "2.3.5";
   pyproject = true;
 
   disabled = python3.pythonOlder "3.9";
@@ -20,7 +20,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "Nitrokey";
     repo = "nitrokey-app2";
     tag = "v${version}";
-    hash = "sha256-BbgP4V0cIctY/oR4/1r1MprkIn+5oyHeFiOQQQ71mNU=";
+    hash = "sha256-zhTDr4GyE4jridK3ee8ae3v5behMbuo86q9WdrBVqQg=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
@@ -42,8 +42,6 @@ python3.pkgs.buildPythonApplication rec {
     usb-monitor
   ];
 
-  pythonRelaxDeps = [ "nitrokey" ];
-
   pythonImportsCheck = [
     "nitrokeyapp"
   ];
