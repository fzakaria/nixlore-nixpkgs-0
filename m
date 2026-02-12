From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cffconvert: add update script
Date: Thu, 12 Feb 2026 01:52:26 +0000
Message-ID: <489613.patch.4427d398b441@nixpkgs.nixlore.dev>
In-Reply-To: <489613@nixpkgs.nixlore.dev>
References: <489613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489613/commits/4427d398b441554b69dda6bb4caf66379f5c55cb
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cffconvert/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/cffconvert/default.nix b/pkgs/development/python-modules/cffconvert/default.nix
index ec60a89ec0b2..c37cfa9622c5 100644
--- a/pkgs/development/python-modules/cffconvert/default.nix
+++ b/pkgs/development/python-modules/cffconvert/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
   setuptools,
   click,
   requests,
@@ -46,6 +47,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "cffconvert" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     changelog = "https://github.com/citation-file-format/cffconvert/blob/${src.rev}/CHANGELOG.md";
     description = "Command line program to validate and convert CITATION.cff files";
