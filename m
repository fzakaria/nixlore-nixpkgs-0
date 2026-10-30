From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sbclPackages.harmony: fix build on darwin
Date: Fri, 30 Oct 2026 05:29:55 +0000
Message-ID: <580810.patch.169bcc563fac@nixpkgs.nixlore.dev>
In-Reply-To: <580810@nixpkgs.nixlore.dev>
References: <580810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580810/commits/169bcc563facdb2b1285b3129f224fcbf649b475
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/lisp-modules/ql.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 6896aa0b9fd2..378da0325f94 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -351,6 +351,15 @@ let
       cl-mixed-pulse = super.cl-mixed-pulse.overrideLispAttrs (o: {
         nativeLibs = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libpulseaudio ];
       });
+      # Quicklisp only lists the Linux drains, and harmony needs OSS on :bsd, which includes macOS
+      harmony = super.harmony.overrideLispAttrs (o: {
+        lispLibs =
+          o.lispLibs
+          ++ lib.optionals stdenv.hostPlatform.isDarwin [
+            self.cl-mixed-coreaudio
+            self.cl-mixed-oss
+          ];
+      });
       _3d-math = super._3d-math.overrideLispAttrs (o: {
         flags = o.flags ++ (if o.program == "sbcl" then [ "--dynamic-space-size 4096" ] else [ ]);
       });
