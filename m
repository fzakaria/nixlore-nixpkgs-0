From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] beetsPackages.alternatives: fix test failures with beets>=2.5
Date: Thu, 16 Oct 2025 10:15:11 +0000
Message-ID: <452540.patch.7c88e84a9393@nixpkgs.nixlore.dev>
In-Reply-To: <452540@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540/commits/7c88e84a93938ba77c27a6708452a8df7385ee2a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/plugins/alternatives.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/audio/beets/plugins/alternatives.nix b/pkgs/tools/audio/beets/plugins/alternatives.nix
index 9e5a8182e47b..6bc2a62d8857 100644
--- a/pkgs/tools/audio/beets/plugins/alternatives.nix
+++ b/pkgs/tools/audio/beets/plugins/alternatives.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   beets,
   python3Packages,
   writableTmpDirAsHomeHook,
@@ -18,6 +19,17 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-jGHRoBBXqJq0r/Gbp7gkuaEFPVMGE6cqQRi84AHTXxQ=";
   };
 
+  patches = [
+    # Fixes build failure by ignoring DeprecationWarning during tests.
+    (fetchpatch {
+      url = "https://github.com/geigerzaehler/beets-alternatives/commit/3c15515edfe62d5d6c8f3fb729bf3dcef41c1ffa.patch";
+      hash = "sha256-gZXftDI5PXJ0c65Z1HLABJ2SlDnXU78xxIEt7IGp8RQ=";
+      excludes = [
+        "poetry.lock"
+      ];
+    })
+  ];
+
   nativeBuildInputs = [
     beets
   ];
