From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pyglossary: enable cmd UI features
Date: Fri, 24 Oct 2025 07:42:44 +0000
Message-ID: <455155.patch.423c5bab5fab@nixpkgs.nixlore.dev>
In-Reply-To: <455155@nixpkgs.nixlore.dev>
References: <455155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455155/commits/423c5bab5fab960d9ed3e1a8a44407f86a00d828
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyglossary/package.nix                 | 6 +++++-
 pkgs/development/python-modules/pyglossary/default.nix | 7 +++++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pyglossary/package.nix b/pkgs/by-name/py/pyglossary/package.nix
index 8c96c385d8a2..3f763dc617c0 100644
--- a/pkgs/by-name/py/pyglossary/package.nix
+++ b/pkgs/by-name/py/pyglossary/package.nix
@@ -2,4 +2,8 @@
   python3,
 }:
 
-python3.pkgs.toPythonApplication python3.pkgs.pyglossary
+python3.pkgs.toPythonApplication (
+  python3.pkgs.pyglossary.override {
+    enableCmd = true;
+  }
+)
diff --git a/pkgs/development/python-modules/pyglossary/default.nix b/pkgs/development/python-modules/pyglossary/default.nix
index 9f9012c06d4a..6617af80e51d 100644
--- a/pkgs/development/python-modules/pyglossary/default.nix
+++ b/pkgs/development/python-modules/pyglossary/default.nix
@@ -21,6 +21,9 @@
   # for GUI only
   pygobject3,
   gtk3,
+  enableCmd ? false,
+  prompt-toolkit,
+  tqdm,
 }:
 
 buildPythonPackage rec {
@@ -58,6 +61,10 @@ buildPythonPackage rec {
   ]
   ++ lib.optionals enableGui [
     pygobject3
+  ]
+  ++ lib.optionals enableCmd [
+    prompt-toolkit
+    tqdm
   ];
 
   buildInputs = lib.optionals enableGui [
