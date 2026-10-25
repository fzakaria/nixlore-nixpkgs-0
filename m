From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wassima: use cacert bundle instead of vendored CA list
Date: Sun, 25 Oct 2026 16:48:43 +0000
Message-ID: <578891.patch.6ad7cc805dfd@nixpkgs.nixlore.dev>
In-Reply-To: <578891@nixpkgs.nixlore.dev>
References: <578891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578891/commits/6ad7cc805dfd5575234655b6bfc49e2eb6e994e1
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/development/python-modules/wassima/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/wassima/default.nix b/pkgs/development/python-modules/wassima/default.nix
index 9888eeef6a01..d2d32b97cf9f 100644
--- a/pkgs/development/python-modules/wassima/default.nix
+++ b/pkgs/development/python-modules/wassima/default.nix
@@ -1,5 +1,6 @@
 {
   buildPythonPackage,
+  cacert,
   fetchFromGitHub,
   hatchling,
   lib,
@@ -18,6 +19,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-cAJLjcFSabSQi7GQTFjaZNxq4BCXCSiCJIFHGZ/Lsyo=";
   };
 
+  postPatch = ''
+    # override the bundled list of trusted CA with the system store
+    sed -i '/^CCADB_BUNDLE: str = """$/,/^"""$/d' src/wassima/_os/_embed.py
+    substituteInPlace src/wassima/_os/_embed.py \
+      --replace-fail "from ..utils import PEM_cert_to_DER_cert" $'from pathlib import Path\n\nfrom ..utils import PEM_cert_to_DER_cert' \
+      --replace-fail "CCADB_BUNDLE.split(boundary)" 'Path("${cacert}/etc/ssl/certs/ca-bundle.crt").read_text(encoding="utf-8").split(boundary)'
+  '';
+
   build-system = [ hatchling ];
 
   pythonImportsCheck = [ "wassima" ];
