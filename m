From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.siuba: fix build with pandas 3
Date: Fri, 27 Nov 2026 18:24:40 +0000
Message-ID: <594295.patch.1b12abab535a@nixpkgs.nixlore.dev>
In-Reply-To: <594295@nixpkgs.nixlore.dev>
References: <594295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594295/commits/1b12abab535ac4c3073fb0f640b21b8bd8d057f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
(cherry picked from commit 703a359baa4e9a81154a3c04fb5bab11ca958195)
---
 pkgs/development/python-modules/siuba/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/siuba/default.nix b/pkgs/development/python-modules/siuba/default.nix
index 6a6819a57c2a..9906521d9506 100644
--- a/pkgs/development/python-modules/siuba/default.nix
+++ b/pkgs/development/python-modules/siuba/default.nix
@@ -27,6 +27,12 @@ buildPythonPackage rec {
     hash = "sha256-rd/yQH3sbZqQAQ1AN44vChe30GMJuIlZj3Ccfv1m3lU=";
   };
 
+  # Remove an unused import of a private module removed in pandas 3.
+  postPatch = ''
+    substituteInPlace siuba/dply/verbs.py \
+      --replace-fail 'from pandas.core.reshape.util import cartesian_product' ""
+  '';
+
   propagatedBuildInputs = [
     numpy
     pandas
