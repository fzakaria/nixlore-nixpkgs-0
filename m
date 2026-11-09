From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.facenet-pytorch: fix version in setup.py
Date: Mon, 09 Nov 2026 16:00:22 +0000
Message-ID: <585546.patch.fcdf15ae903c@nixpkgs.nixlore.dev>
In-Reply-To: <585546@nixpkgs.nixlore.dev>
References: <585546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585546/commits/fcdf15ae903cdd77dbd0b2cb31a8210f1a00a8c5
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../development/python-modules/facenet-pytorch/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/facenet-pytorch/default.nix b/pkgs/development/python-modules/facenet-pytorch/default.nix
index fd3faa8b2a65..2c75920445df 100644
--- a/pkgs/development/python-modules/facenet-pytorch/default.nix
+++ b/pkgs/development/python-modules/facenet-pytorch/default.nix
@@ -24,6 +24,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-3YVyqKgVLD5aePwyVQA8kOiqx32kqg9lxU2uwPWGkCU=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        "VERSION = '2.5.2'" \
+        "VERSION = '${finalAttrs.version}'"
+  '';
+
   build-system = [
     setuptools
   ];
