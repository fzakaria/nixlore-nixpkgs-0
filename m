From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: patch CVE-2026-9712
Date: Wed, 27 May 2026 19:18:07 +0000
Message-ID: <524971.patch.72e4093b0801@nixpkgs.nixlore.dev>
In-Reply-To: <524971@nixpkgs.nixlore.dev>
References: <524971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524971/commits/72e4093b080144a6179e5466f5271b9288162bc5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pretix.eu/about/en/blog/20260527-release-2026-4-2/
---
 pkgs/by-name/pr/pretix/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index ade92ce1e33c..996fdccd9c3f 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   fetchPypi,
+  fetchpatch,
   nodejs,
   python3,
   gettext,
@@ -78,6 +79,13 @@ python.pkgs.buildPythonApplication rec {
     # Discover pretix.plugin entrypoints during build and add them into
     # INSTALLED_APPS, so that their static files are collected.
     ./plugin-build.patch
+
+    (fetchpatch {
+      name = "CVE-2026-9712.patch";
+      url = "https://github.com/pretix/pretix/commit/db520994041964f6ff26917bfc88dfacb2b1b5ea.patch";
+      excludes = [ "src/pretix/__init__.py" ];
+      hash = "sha256-NejLY78O+Ahx+dDED+GZ8nY04sxrKWCN5kBlwusyAjw=";
+    })
   ];
 
   pythonRelaxDeps = [
