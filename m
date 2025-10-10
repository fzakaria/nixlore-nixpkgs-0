From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] super-slicer: do not apply webkitgtk 4.1 patch that does not apply
Date: Fri, 10 Oct 2025 02:15:07 +0000
Message-ID: <450527.patch.29755c0efa33@nixpkgs.nixlore.dev>
In-Reply-To: <450527@nixpkgs.nixlore.dev>
References: <450527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450527/commits/29755c0efa3324be2fe428b3861927b00e7d8452
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 23dfd98ffcf0d97caf5d55ace4ec79d8a93bf667)
---
 pkgs/applications/misc/prusa-slicer/super-slicer.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
index 22ba96255324..7c2c70ee9c8f 100644
--- a/pkgs/applications/misc/prusa-slicer/super-slicer.nix
+++ b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
@@ -123,6 +123,9 @@ let
       hash = "sha256-xGL5I2+bPjmZGSTYe1L7VAmvLHbwd934o/cxg9baEvQ=";
       fetchSubmodules = true;
     };
+    patches = [
+      ../../../by-name/wx/wxGTK31/0001-fix-assertion-using-hide-in-destroy.patch
+    ];
   });
   prusa-slicer-deps-override = prusa-slicer.override {
     wxGTK-override = wxGTK31-prusa;
