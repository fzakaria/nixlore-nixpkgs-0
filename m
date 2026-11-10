From: "Kevin Boulain" <kevin@boula.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.zig-mode: don't reference pkgs.zig
Date: Tue, 10 Nov 2026 21:39:49 +0000
Message-ID: <586421.patch.57897ad8b199@nixpkgs.nixlore.dev>
In-Reply-To: <586421@nixpkgs.nixlore.dev>
References: <586421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586421/commits/57897ad8b1996fb5cb557e19d3d51eadccd9f95c
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts f7ed0918af7fd24cb554891a4f8cb145acf018e3.
As discussed in #343470, explicitly referencing the Zig compiler adds
1.8GB to the closure and changes the default of picking the Zig compiler
from the user's PATH to nixpkgs's Zig, which might be undesirable for a
still unstable compiler.
---
 .../editors/emacs/elisp-packages/melpa-packages.nix        | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 08c3b7c79d87..1cc907f2c43b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -554,13 +554,6 @@ let
             nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ [ pkgs.git ];
           });
 
-          zig-mode = super.zig-mode.overrideAttrs (attrs: {
-            postPatch = attrs.postPatch or "" + ''
-              substituteInPlace zig-mode.el \
-                --replace-fail 'zig-zig-bin "zig"' 'zig-zig-bin "${lib.getExe pkgs.zig}"'
-            '';
-          });
-
           zmq = super.zmq.overrideAttrs (old: {
             stripDebugList = [ "share" ];
             preBuild = ''
