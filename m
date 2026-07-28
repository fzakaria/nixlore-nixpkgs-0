From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcoredbg: only put the main binary in bin on linux
Date: Tue, 28 Jul 2026 00:12:11 +0000
Message-ID: <546493.patch.9c08dc34fc3e@nixpkgs.nixlore.dev>
In-Reply-To: <546493@nixpkgs.nixlore.dev>
References: <546493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546493/commits/9c08dc34fc3e490a12249a9f2734c9bf30e8f0ed
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcoredbg/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netcoredbg/package.nix b/pkgs/by-name/ne/netcoredbg/package.nix
index cbfac3b69565..1d01956548e4 100644
--- a/pkgs/by-name/ne/netcoredbg/package.nix
+++ b/pkgs/by-name/ne/netcoredbg/package.nix
@@ -98,9 +98,13 @@ stdenv.mkDerivation {
     mkdir -p $out/share/netcoredbg $out/bin
     cp ${unmanaged}/* $out/share/netcoredbg
     cp ./lib/netcoredbg/* $out/share/netcoredbg
+    ln -s $out/share/netcoredbg/netcoredbg "$out/bin/"
+  ''
+  +
     # darwin won't work unless we link all files
-    ln -s $out/share/netcoredbg/* "$out/bin/"
-  '';
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      ln -s $out/share/netcoredbg/* "$out/bin/"
+    '';
 
   passthru = {
     inherit (managed) fetch-deps;
