From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] glances: remove superfluous pythonOlder
Date: Thu, 02 Apr 2026 15:57:13 +0000
Message-ID: <506048.patch.2de965af6e29@nixpkgs.nixlore.dev>
In-Reply-To: <506048@nixpkgs.nixlore.dev>
References: <506048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506048/commits/2de965af6e293fb46b4b5c425235bd46830c4b61
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 23cd1b80e1f622aaa08f6d277582e8d9f69f922b)
---
 pkgs/applications/system/glances/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
index 5c25b9ebaabf..856f9ea8fab9 100644
--- a/pkgs/applications/system/glances/default.nix
+++ b/pkgs/applications/system/glances/default.nix
@@ -3,7 +3,6 @@
   buildPythonApplication,
   fetchFromGitHub,
   isPyPy,
-  pythonOlder,
   lib,
   defusedxml,
   packaging,
@@ -31,7 +30,7 @@ buildPythonApplication rec {
   version = "4.3.3";
   pyproject = true;
 
-  disabled = isPyPy || pythonOlder "3.9";
+  disabled = isPyPy;
 
   src = fetchFromGitHub {
     owner = "nicolargo";
