From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rbtools: add update script and changelog
Date: Wed, 11 Nov 2026 20:25:10 +0000
Message-ID: <586890.patch.7dc10b41bbbf@nixpkgs.nixlore.dev>
In-Reply-To: <586890@nixpkgs.nixlore.dev>
References: <586890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586890/commits/7dc10b41bbbf095996c4fc6e2c445c8409a3cc77
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package had no update script. Upstream tags are named `release-<version>`, so pass a matching `--version-regex`.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/rbtools/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/rbtools/default.nix b/pkgs/development/python-modules/rbtools/default.nix
index 29d9845dc686..44a1c96581bb 100644
--- a/pkgs/development/python-modules/rbtools/default.nix
+++ b/pkgs/development/python-modules/rbtools/default.nix
@@ -8,6 +8,7 @@
   texttable,
   tqdm,
   certifi,
+  nix-update-script,
   housekeeping,
   puremagic,
   pydiffx,
@@ -82,7 +83,15 @@ buildPythonPackage rec {
     "rbtools/clients/tests/test_scanning.py::ScanningTests::test_scanning_nested_repos_2"
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "release-(.*)"
+    ];
+  };
+
   meta = {
+    changelog = "https://github.com/reviewboard/rbtools/blob/release-${version}/docs/releasenotes/${version}.rst";
     homepage = "https://www.reviewboard.org/docs/rbtools/dev/";
     description = "RBTools is a set of command line tools for working with Review Board and RBCommons";
     mainProgram = "rbt";
