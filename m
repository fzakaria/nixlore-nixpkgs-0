From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pgmpy: explicitly add setuptools to build-system
Date: Thu, 10 Sep 2026 06:40:57 +0000
Message-ID: <561826.patch.c42d04c88f43@nixpkgs.nixlore.dev>
In-Reply-To: <561826@nixpkgs.nixlore.dev>
References: <561826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561826/commits/c42d04c88f430a87dc6195f03e7506502e2b313d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgmpy/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pgmpy/default.nix b/pkgs/development/python-modules/pgmpy/default.nix
index bb4a5e1432d9..45a4ca4e54d3 100644
--- a/pkgs/development/python-modules/pgmpy/default.nix
+++ b/pkgs/development/python-modules/pgmpy/default.nix
@@ -4,6 +4,9 @@
   buildPythonPackage,
   fetchFromGitHub,
 
+  # build-system
+  setuptools,
+
   # dependencies
   google-generativeai,
   huggingface-hub,
@@ -41,6 +44,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-qZoyeUaRsatWUiFoL1VaRqApjM/AFS8xqTjVBcUpYas=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   dependencies = [
     google-generativeai
     huggingface-hub
