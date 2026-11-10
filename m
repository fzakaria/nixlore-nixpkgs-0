From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] python3Packages.fluent-runtime: fix updateScript
Date: Tue, 10 Nov 2026 05:35:18 +0000
Message-ID: <585926.patch.c95fb945c825@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/c95fb945c825ef79d66217d3b08cd985f9cf1f72
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 .../development/python-modules/python-fluent/fluent-runtime.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-fluent/fluent-runtime.nix b/pkgs/development/python-modules/python-fluent/fluent-runtime.nix
index 9819bb990d9a..26c897ed2b02 100644
--- a/pkgs/development/python-modules/python-fluent/fluent-runtime.nix
+++ b/pkgs/development/python-modules/python-fluent/fluent-runtime.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   lib,
   pytestCheckHook,
   setuptools,
@@ -53,6 +54,7 @@ buildPythonPackage {
   passthru = {
     # bulk updater uses wrong tag
     skipBulkUpdate = true;
+    updateScript = gitUpdater { rev-prefix = "fluent.runtime@"; };
   };
 
   meta = {
