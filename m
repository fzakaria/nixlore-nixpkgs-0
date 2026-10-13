From: "Holiu618" <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notepad-next: fix build on darwin
Date: Tue, 13 Oct 2026 16:17:02 +0000
Message-ID: <573646.patch.9f1d89fec8a9@nixpkgs.nixlore.dev>
In-Reply-To: <573646@nixpkgs.nixlore.dev>
References: <573646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573646/commits/9f1d89fec8a9e72d8d99be36f699b2c88c3e6a00
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notepad-next/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/notepad-next/package.nix b/pkgs/by-name/no/notepad-next/package.nix
index 414a53a0aece..5f3e87cf804d 100644
--- a/pkgs/by-name/no/notepad-next/package.nix
+++ b/pkgs/by-name/no/notepad-next/package.nix
@@ -103,8 +103,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mv $out/bin $out/Applications
-    rm -fr $out/share
+    mkdir -p $out/Applications
+    mv $out/NotepadNext.app $out/Applications/
+    rm -rf $out/share
     mkdir -p $out/bin
     ln -s $out/Applications/NotepadNext.app/Contents/MacOS/NotepadNext $out/bin/NotepadNext
   '';
