From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mailhog: use binary wrapper for sendmail
Date: Tue, 24 Nov 2026 19:05:37 +0000
Message-ID: <592681.patch.a610c059aa4f@nixpkgs.nixlore.dev>
In-Reply-To: <592681@nixpkgs.nixlore.dev>
References: <592681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592681/commits/a610c059aa4f9c95713705b5bb70005ced8d3957
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #570085 the build for this module fails because mailhog-sendmail
is a shell script. This commit changes this to makeBinaryWrapper which
turns into an executable instead.
---
 nixos/modules/services/mail/mailhog.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/mail/mailhog.nix b/nixos/modules/services/mail/mailhog.nix
index 038f5f0bbf2f..89e3e8b2e15e 100644
--- a/nixos/modules/services/mail/mailhog.nix
+++ b/nixos/modules/services/mail/mailhog.nix
@@ -18,9 +18,17 @@ let
     ++ cfg.extraArgs
   );
 
-  mhsendmail = pkgs.writeShellScriptBin "mailhog-sendmail" ''
-    exec ${lib.getExe pkgs.mailhog} sendmail $@
-  '';
+  mhsendmail =
+    pkgs.runCommand "mailhog-sendmail"
+      {
+        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
+        meta.mainProgram = "mailhog-sendmail";
+      }
+      ''
+        mkdir -p $out/bin
+        makeBinaryWrapper ${lib.getExe pkgs.mailhog} $out/bin/mailhog-sendmail \
+          --add-flags sendmail
+      '';
 in
 {
   ###### interface
