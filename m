From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] beetsPackages.alternatives: use correct category for poetry-core
Date: Thu, 16 Oct 2025 10:15:12 +0000
Message-ID: <452540.patch.1f6d9c8190cf@nixpkgs.nixlore.dev>
In-Reply-To: <452540@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540/commits/1f6d9c8190cf465e99fd4306460e191c9c8cf23d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/plugins/alternatives.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/alternatives.nix b/pkgs/tools/audio/beets/plugins/alternatives.nix
index 6bc2a62d8857..6085a82064f8 100644
--- a/pkgs/tools/audio/beets/plugins/alternatives.nix
+++ b/pkgs/tools/audio/beets/plugins/alternatives.nix
@@ -30,12 +30,12 @@ python3Packages.buildPythonApplication rec {
     })
   ];
 
-  nativeBuildInputs = [
-    beets
+  build-system = [
+    python3Packages.poetry-core
   ];
 
-  dependencies = [
-    python3Packages.poetry-core
+  nativeBuildInputs = [
+    beets
   ];
 
   nativeCheckInputs =
