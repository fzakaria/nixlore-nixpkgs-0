From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildstream-plugins: ignore Git tags containing `*dev*`
Date: Fri, 06 Mar 2026 13:31:56 +0000
Message-ID: <497223.patch.55ab1a546cc8@nixpkgs.nixlore.dev>
In-Reply-To: <497223@nixpkgs.nixlore.dev>
References: <497223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497223/commits/55ab1a546cc8984a12ade04618934458f7ce2084
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tags containing `*dev*` on official BuildStream projects are for
pre-releases, and should not be included in the passthru updateScript.

This is needed after https://github.com/NixOS/nixpkgs/pull/493236 showed
a issue with the updateScript.

(cherry picked from commit f8a58eb351b3ffae4721896cd7f0113c7bda529d)
---
 .../python-modules/buildstream-plugins/default.nix           | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
index 201db0932bab..1159c4cafab5 100644
--- a/pkgs/development/python-modules/buildstream-plugins/default.nix
+++ b/pkgs/development/python-modules/buildstream-plugins/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   setuptools,
   cython,
 }:
@@ -29,6 +30,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "buildstream_plugins" ];
 
+  passthru.updateScript = gitUpdater {
+    ignoredVersions = "dev";
+  };
+
   meta = {
     description = "BuildStream plugins";
     homepage = "https://github.com/apache/buildstream-plugins";
