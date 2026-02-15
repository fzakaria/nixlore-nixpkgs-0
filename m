From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] autosuspend: generate doc and man
Date: Sun, 15 Feb 2026 22:58:21 +0000
Message-ID: <490855.patch.3b636d180f30@nixpkgs.nixlore.dev>
In-Reply-To: <490855@nixpkgs.nixlore.dev>
References: <490855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490855/commits/3b636d180f30008b969a18cea38461aff1fc6b27
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autosuspend/package.nix | 34 +++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/pkgs/by-name/au/autosuspend/package.nix b/pkgs/by-name/au/autosuspend/package.nix
index f6dd6ed15447..f03d0d0e9de0 100644
--- a/pkgs/by-name/au/autosuspend/package.nix
+++ b/pkgs/by-name/au/autosuspend/package.nix
@@ -3,6 +3,9 @@
   dbus,
   fetchFromGitHub,
   python3,
+  sphinxHook,
+  withDocs ? true,
+  withMan ? true,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -10,6 +13,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   version = "10.0.0";
   pyproject = true;
 
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals withDocs [ "doc" ]
+  ++ lib.optionals withMan [ "man" ];
+
   src = fetchFromGitHub {
     owner = "languitar";
     repo = "autosuspend";
@@ -17,6 +26,21 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-o9Jpb4i2/SJ3s3h5sclNjpaN/UFk1YbpPf7b3rGXLRg=";
   };
 
+  postPatch = ''
+    # This mapping triggers network access on docs generation
+    substituteInPlace doc/source/conf.py \
+      --replace-fail 'intersphinx_mapping' '# intersphinx_mapping'
+  '';
+
+  nativeBuildInputs = lib.optionals (withDocs || withMan) (
+    [
+      sphinxHook
+    ]
+    ++ finalAttrs.passthru.optional-dependencies.docs
+  );
+
+  sphinxBuilders = lib.optionals withDocs [ "html" ] ++ lib.optionals withMan [ "man" ];
+
   build-system = with python3.pkgs; [
     setuptools
   ];
@@ -36,6 +60,16 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     tzlocal
   ];
 
+  optional-dependencies = {
+    docs = with python3.pkgs; [
+      furo
+      recommonmark
+      sphinx-autodoc-typehints
+      sphinx-issues
+      sphinxcontrib-plantuml
+    ];
+  };
+
   nativeCheckInputs = with python3.pkgs; [
     dbus
     freezegun
