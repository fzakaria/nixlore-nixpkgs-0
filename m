From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildstream-plugins: ignore Git tags containing `*dev*`
Date: Mon, 23 Feb 2026 23:49:55 +0000
Message-ID: <493485.patch.f8a58eb351b3@nixpkgs.nixlore.dev>
In-Reply-To: <493485@nixpkgs.nixlore.dev>
References: <493485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493485/commits/f8a58eb351b3ffae4721896cd7f0113c7bda529d
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tags containing `*dev*` on official BuildStream projects are for
pre-releases, and should not be included in the passthru updateScript.

This is needed after https://github.com/NixOS/nixpkgs/pull/493236 showed
a issue with the updateScript.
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
