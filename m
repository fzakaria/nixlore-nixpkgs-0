From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sbclPackages.cl-mixed: add libmixed dependency
Date: Fri, 30 Oct 2026 05:29:53 +0000
Message-ID: <580810.patch.99d9eeee7885@nixpkgs.nixlore.dev>
In-Reply-To: <580810@nixpkgs.nixlore.dev>
References: <580810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580810/commits/99d9eeee7885d38a3cce2f66a7e222647a0d0ed4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/lisp-modules/ql.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 1b29065a45e2..e08a6d7c0509 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -338,6 +338,9 @@ let
       vk = super.vk.overrideLispAttrs (o: {
         nativeLibs = [ pkgs.vulkan-loader ];
       });
+      cl-mixed = super.cl-mixed.overrideLispAttrs (o: {
+        nativeLibs = [ pkgs.libmixed ];
+      });
       _3d-math = super._3d-math.overrideLispAttrs (o: {
         flags = o.flags ++ (if o.program == "sbcl" then [ "--dynamic-space-size 4096" ] else [ ]);
       });
