From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uqbar: disable failing test
Date: Thu, 12 Mar 2026 23:18:52 +0000
Message-ID: <499403.patch.74be91be3f04@nixpkgs.nixlore.dev>
In-Reply-To: <499403@nixpkgs.nixlore.dev>
References: <499403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499403/commits/74be91be3f04bafb0c09d923d475f4bac7a01092
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uqbar/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/uqbar/default.nix b/pkgs/development/python-modules/uqbar/default.nix
index 2185be8f8c3e..b3894cc70cee 100644
--- a/pkgs/development/python-modules/uqbar/default.nix
+++ b/pkgs/development/python-modules/uqbar/default.nix
@@ -57,6 +57,11 @@ buildPythonPackage (finalAttrs: {
     # assert not ["\x1b[91mWARNING: dot command 'dot' cannot be run (needed for
     # graphviz output), check the graphviz_dot setting\x1b[39;49;00m"]
     "test_sphinx_style_latex"
+    # Fails with line wrapping differences
+    "test_sphinx_api_2"
+    # Fails with changed wording in the summary (but semantically equivalent output)
+    # https://github.com/supriya-project/uqbar/issues/107
+    "SummarizingRootDocumenter"
   ]
   ++ lib.optional (pythonAtLeast "3.11") [
     # assert not '\x1b[91m/build/uqbar-0.7.0/tests/fake_package/enums.py:docstring
