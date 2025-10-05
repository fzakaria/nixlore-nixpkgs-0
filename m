From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] commitizen: pin prompt-toolkit at 3.0.51 until compatibility issue fixed
Date: Sun, 05 Oct 2025 20:05:19 +0000
Message-ID: <448944.patch.26b33b1aaae7@nixpkgs.nixlore.dev>
In-Reply-To: <448944@nixpkgs.nixlore.dev>
References: <448944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448944/commits/26b33b1aaae7648f39b03a6a0cb761276a88e82f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commitizen/package.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 4bd8b43e288c..23584dd8a97d 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -1,15 +1,31 @@
 {
   lib,
+  python3,
+  fetchPypi,
   fetchFromGitHub,
   gitMinimal,
   stdenv,
   installShellFiles,
   nix-update-script,
-  python3Packages,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
-
+let
+  # commitizen 4.9.1 is not compatible with version 3.0.52 of prompt-toolkit
+  python = python3.override {
+    packageOverrides = self: super: {
+      prompt-toolkit = super.prompt-toolkit.overridePythonAttrs (oldAttrs: rec {
+        version = "3.0.51";
+        pname = "prompt_toolkit";
+        src = fetchPypi {
+          inherit pname version;
+          hash = "sha256-kxoWLjsn/JDIbxtIux+yxSjCdhR15XycBt4TMRx7VO0=";
+        };
+      });
+    };
+  };
+  python3Packages = python.pkgs;
+in
 python3Packages.buildPythonPackage rec {
   pname = "commitizen";
   version = "4.9.1";
@@ -41,6 +57,7 @@ python3Packages.buildPythonPackage rec {
     importlib-metadata
     jinja2
     packaging
+    prompt-toolkit
     pyyaml
     questionary
     termcolor
