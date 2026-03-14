From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixoscope: add checks
Date: Sat, 14 Mar 2026 12:37:31 +0000
Message-ID: <499815.patch.1ac0a6bf3aa9@nixpkgs.nixlore.dev>
In-Reply-To: <499815@nixpkgs.nixlore.dev>
References: <499815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499815/commits/1ac0a6bf3aa9f46d6d44272f6278bb5451a37623
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixoscope/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ni/nixoscope/package.nix b/pkgs/by-name/ni/nixoscope/package.nix
index d88506635a22..4e38695677c6 100644
--- a/pkgs/by-name/ni/nixoscope/package.nix
+++ b/pkgs/by-name/ni/nixoscope/package.nix
@@ -2,6 +2,8 @@
   fetchFromGitHub,
   lib,
   python3Packages,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonPackage rec {
@@ -24,6 +26,18 @@ python3Packages.buildPythonPackage rec {
     graphviz
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  unittestFlags = [
+    "-s"
+    "tests"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Visualize dependencies between NixOS modules";
     homepage = "https://github.com/giomf/NixoScope";
