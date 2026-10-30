From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sbclPackages.cl-mixed-{alsa,pipewire,pulse}: add native libs
Date: Fri, 30 Oct 2026 05:29:54 +0000
Message-ID: <580810.patch.47c619247e58@nixpkgs.nixlore.dev>
In-Reply-To: <580810@nixpkgs.nixlore.dev>
References: <580810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580810/commits/47c619247e583ca76ea238fe4ca4f2ac14fcf35c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/lisp-modules/ql.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index e08a6d7c0509..6896aa0b9fd2 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -341,6 +341,16 @@ let
       cl-mixed = super.cl-mixed.overrideLispAttrs (o: {
         nativeLibs = [ pkgs.libmixed ];
       });
+      # Harmony only uses these drains on Linux, but Quicklisp lists them everywhere
+      cl-mixed-alsa = super.cl-mixed-alsa.overrideLispAttrs (o: {
+        nativeLibs = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.alsa-lib ];
+      });
+      cl-mixed-pipewire = super.cl-mixed-pipewire.overrideLispAttrs (o: {
+        nativeLibs = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.pipewire ];
+      });
+      cl-mixed-pulse = super.cl-mixed-pulse.overrideLispAttrs (o: {
+        nativeLibs = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libpulseaudio ];
+      });
       _3d-math = super._3d-math.overrideLispAttrs (o: {
         flags = o.flags ++ (if o.program == "sbcl" then [ "--dynamic-space-size 4096" ] else [ ]);
       });
