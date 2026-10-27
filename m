From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/43] chatterino2: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:29 +0000
Message-ID: <579597.patch.9ea01b959b8e@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/9ea01b959b8ee7e492258be8ff81caacbb5f3203
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ch/chatterino2/common.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ch/chatterino2/common.nix b/pkgs/by-name/ch/chatterino2/common.nix
index 665866ba3508..4260b76688cb 100644
--- a/pkgs/by-name/ch/chatterino2/common.nix
+++ b/pkgs/by-name/ch/chatterino2/common.nix
@@ -55,10 +55,14 @@ stdenv.mkDerivation {
     (lib.cmakeBool "CHATTERINO_UPDATER" false)
   ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    mv $out/bin/chatterino.app $out/Applications
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 ../resources/com.chatterino.chatterino.appdata.xml -t $out/share/metainfo
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications
+      mv $out/bin/chatterino.app $out/Applications
+    '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
     ln -s $out/Applications/chatterino.app/Contents/MacOS/chatterino $out/bin/chatterino
