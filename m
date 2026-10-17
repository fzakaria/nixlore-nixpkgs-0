From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.testers.runCommand.bork: fix build
Date: Sat, 17 Oct 2026 18:57:30 +0000
Message-ID: <575357.patch.eabd0b278248@nixpkgs.nixlore.dev>
In-Reply-To: <575357@nixpkgs.nixlore.dev>
References: <575357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575357/commits/eabd0b278248ccefe29ffc42902d89c4abfd125e
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/development/python-modules/bork/tests.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bork/tests.nix b/pkgs/development/python-modules/bork/tests.nix
index 7d5c84f2bc35..197da776f053 100644
--- a/pkgs/development/python-modules/bork/tests.nix
+++ b/pkgs/development/python-modules/bork/tests.nix
@@ -4,17 +4,23 @@
   bork,
   cacert,
   git,
-  pytest,
 }:
+let
+  # Single env so we do not pollute $PYTHONPATH: separate nativeBuildInputs
+  # leak it into bork's PEP517 isolated builds, breaking their dep resolution.
+  pythonEnv = bork.pythonModule.withPackages (ps: [
+    ps.bork
+    ps.pytest
+  ]);
+in
 {
   # a.k.a. `tests.testers.runCommand.bork`
   pytest-network = testers.runCommand {
     name = "bork-pytest-network";
     nativeBuildInputs = [
-      bork
+      pythonEnv
       cacert
       git
-      pytest
     ];
     script = ''
       # Copy the source tree over, and make it writeable
