From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbit-manage: 4.14.0 -> 4.15.0
Date: Sat, 07 Nov 2026 20:08:33 +0000
Message-ID: <584668.patch.57580ce7d5a4@nixpkgs.nixlore.dev>
In-Reply-To: <584668@nixpkgs.nixlore.dev>
References: <584668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584668/commits/57580ce7d5a48840fa6c0f9fb7bdd153ee35d1b1
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbit-manage/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qb/qbit-manage/package.nix b/pkgs/by-name/qb/qbit-manage/package.nix
index c0693d0e68d7..b05796336667 100644
--- a/pkgs/by-name/qb/qbit-manage/package.nix
+++ b/pkgs/by-name/qb/qbit-manage/package.nix
@@ -8,13 +8,13 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "qbit-manage";
-  version = "4.14.0";
+  version = "4.15.0";
 
   src = fetchFromGitHub {
     owner = "StuffAnThings";
     repo = "qbit_manage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1wiNvmGtt1tP+x5blzsPabAlLOOImy+HIsRGmUq0QoM=";
+    hash = "sha256-8kBrtOsoWxz6hjjDS/bVfIrxDrIlQD5JNowinOnNUIA=";
   };
 
   pyproject = true;
@@ -40,6 +40,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     uvicorn
   ];
 
+  pythonRelaxDeps = [
+    "fastapi"
+    "uvicorn"
+  ];
+
   passthru = {
     updateScript = nix-update-script { };
     tests = {
