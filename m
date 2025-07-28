From: "Ilia" <istudyatuni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inlyne: install .desktop file
Date: Mon, 28 Jul 2025 16:39:53 +0000
Message-ID: <429131.patch.1970193638a5@nixpkgs.nixlore.dev>
In-Reply-To: <429131@nixpkgs.nixlore.dev>
References: <429131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429131/commits/1970193638a51e463df8b16cebb42356f04b123b
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inlyne/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/in/inlyne/package.nix b/pkgs/by-name/in/inlyne/package.nix
index ac90d2101b61..de43b8708ce8 100644
--- a/pkgs/by-name/in/inlyne/package.nix
+++ b/pkgs/by-name/in/inlyne/package.nix
@@ -50,12 +50,16 @@ rustPlatform.buildRustPackage rec {
     "--skip=watcher::tests::the_gauntlet"
   ];
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd inlyne \
-      --bash completions/inlyne.bash \
-      --fish completions/inlyne.fish \
-      --zsh completions/_inlyne
-  '';
+  postInstall =
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd inlyne \
+        --bash completions/inlyne.bash \
+        --fish completions/inlyne.fish \
+        --zsh completions/_inlyne
+    ''
+    + ''
+      install -Dm444 assets/inlyne.desktop -t $out/share/applications
+    '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf $out/bin/inlyne \
