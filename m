From: "tf" <kaersagen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qcad: fix icon attribute in desktop file for proper display
Date: Fri, 16 Jan 2026 12:02:41 +0000
Message-ID: <480678.patch.952d7540b887@nixpkgs.nixlore.dev>
In-Reply-To: <480678@nixpkgs.nixlore.dev>
References: <480678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480678/commits/952d7540b887570bd7a8026fed61b6ac044d6993
X-GitHub-Login: TorosFanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qcad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix
index cd78cf81cb8e..5f3885b34910 100644
--- a/pkgs/applications/misc/qcad/default.nix
+++ b/pkgs/applications/misc/qcad/default.nix
@@ -102,7 +102,7 @@ stdenv.mkDerivation rec {
     install -Dm555 -t $out/lib release/libqcadecmaapi${stdenv.hostPlatform.extensions.sharedLibrary}
 
     install -Dm444 -t $out/share/applications qcad.desktop
-    install -Dm644 -t $out/share/pixmaps      scripts/qcad_icon.png
+    substituteInPlace $out/share/applications/qcad.desktop --replace 'Icon=org.qcad.QCAD' 'Icon=qcad'
 
     cp -r scripts $out/lib
     cp -r plugins $out/lib/plugins
