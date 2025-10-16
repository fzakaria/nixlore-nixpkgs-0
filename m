From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] beetsPackages.audible: small formatting changes
Date: Thu, 16 Oct 2025 10:15:16 +0000
Message-ID: <452540.patch.bc20c9aa9364@nixpkgs.nixlore.dev>
In-Reply-To: <452540@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540/commits/bc20c9aa9364268277052dc1f03dcf9931c091d6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly, put build-system right after src, as it is strongly coupled to
it.
---
 pkgs/tools/audio/beets/plugins/audible.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/audible.nix b/pkgs/tools/audio/beets/plugins/audible.nix
index 9bc10074d2f2..50176db667cd 100644
--- a/pkgs/tools/audio/beets/plugins/audible.nix
+++ b/pkgs/tools/audio/beets/plugins/audible.nix
@@ -5,6 +5,7 @@
   nix-update-script,
   python3Packages,
 }:
+
 python3Packages.buildPythonApplication rec {
   pname = "beets-audible";
   version = "1.0.2";
@@ -17,16 +18,16 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-6rf8U63SW+gwfT7ZdN/ymYKHRs0HSMDTP2ZBfULLsJs=";
   };
 
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
   nativeBuildInputs = [
     beets
   ];
 
   pythonRelaxDeps = true;
 
-  build-system = with python3Packages; [
-    hatchling
-  ];
-
   dependencies = with python3Packages; [
     markdownify
     natsort
