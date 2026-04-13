From: "username-generic" <username-generic@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: add shell completions
Date: Mon, 13 Apr 2026 20:44:09 +0000
Message-ID: <509723.patch.9c3db7cffbc4@nixpkgs.nixlore.dev>
In-Reply-To: <509723@nixpkgs.nixlore.dev>
References: <509723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509723/commits/9c3db7cffbc448ec3f1c5c1c1ab3a02a6d5c170c
X-GitHub-Login: username-generic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 80bc56cd149d..e14f5948fc0b 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -26,6 +26,7 @@
   which,
   jq,
   writableTmpDirAsHomeHook,
+  installShellFiles,
   flutterTools ? null,
 }@args:
 
@@ -70,6 +71,7 @@ let
       makeWrapper
       jq
       gitMinimal
+      installShellFiles
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];
     strictDeps = true;
@@ -158,6 +160,12 @@ let
       runHook postInstall
     '';
 
+    postInstall = ''
+      $out/bin/flutter bash-completion "$TMPDIR/flutter.bash"
+      installShellCompletion --bash "$TMPDIR/flutter.bash"
+      installShellCompletion --zsh "$TMPDIR/flutter.bash"
+    '';
+
     doInstallCheck = true;
     nativeInstallCheckInputs = [
       which
