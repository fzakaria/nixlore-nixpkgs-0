From: "Ayush Thoren" <ayushthoren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauon: fix desktop entry executable
Date: Wed, 09 Sep 2026 23:27:54 +0000
Message-ID: <561757.patch.a48bee002bfd@nixpkgs.nixlore.dev>
In-Reply-To: <561757@nixpkgs.nixlore.dev>
References: <561757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561757/commits/a48bee002bfd48b33c64abd61d37f8787f30d9bf
X-GitHub-Login: ayushthoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index 6be51d2985af..592177da551e 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -156,7 +156,7 @@ python3Packages.buildPythonApplication {
   ];
 
   postInstall = ''
-    mv $out/bin/tauonmb $out/bin/tauon
+    ln -s tauonmb $out/bin/tauon
     mkdir -p $out/share/applications
     install -Dm755 extra/tauonmb.desktop $out/share/applications/tauonmb.desktop
     mkdir -p $out/share/icons/hicolor/scalable/apps
@@ -168,7 +168,7 @@ python3Packages.buildPythonApplication {
 
   meta = {
     description = "Linux desktop music player from the future";
-    mainProgram = "tauon";
+    mainProgram = "tauonmb";
     homepage = "https://tauonmusicbox.rocks/";
     changelog = "https://github.com/Taiko2k/Tauon/releases/tag/v${version}";
     license = lib.licenses.gpl3;
