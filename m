From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python3Packages.onnxruntime: disable updateScript, src is onnxruntime.dist
Date: Tue, 10 Nov 2026 03:33:49 +0000
Message-ID: <585891.patch.fe679343a3c9@nixpkgs.nixlore.dev>
In-Reply-To: <585891@nixpkgs.nixlore.dev>
References: <585891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585891/commits/fe679343a3c91bf3c58d8b3cab6243d113f7ea6c
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/development/python-modules/onnxruntime/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 3e33769956f1..7d41fc3acb08 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -97,5 +97,8 @@ buildPythonPackage {
         "onnxruntime"
       ];
 
+  # src is onnxruntime.dist: the top-level onnxruntime package is updated instead
+  passthru.updateScript = null;
+
   meta = onnxruntime.meta;
 }
