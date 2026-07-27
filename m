From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python3-sipsimple: fix build
Date: Mon, 27 Jul 2026 06:09:40 +0000
Message-ID: <546189.patch.46cdc28c9eb4@nixpkgs.nixlore.dev>
In-Reply-To: <546189@nixpkgs.nixlore.dev>
References: <546189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546189/commits/46cdc28c9eb46436740464e7543f437e1e0d3175
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/python3-sipsimple/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/python3-sipsimple/default.nix b/pkgs/development/python-modules/python3-sipsimple/default.nix
index 0cb17e89985b..d58c3525efb5 100644
--- a/pkgs/development/python-modules/python3-sipsimple/default.nix
+++ b/pkgs/development/python-modules/python3-sipsimple/default.nix
@@ -54,6 +54,9 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace get_dependencies.sh \
       --replace-fail 'sudo apt' 'echo Skipping sudo apt'
+
+    substituteInPlace sipsimple/__info__.py \
+      --replace-fail '__version__ = "5.3.3"' '__version__ = "${finalAttrs.version}"'
   '';
 
   strictDeps = true;
