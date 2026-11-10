From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] sing-box: use correct GOOS/GOARCH source
Date: Tue, 10 Nov 2026 17:21:46 +0000
Message-ID: <586267.patch.60b29dff92cc@nixpkgs.nixlore.dev>
In-Reply-To: <586267@nixpkgs.nixlore.dev>
References: <586267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586267/commits/60b29dff92cc833e1527c778b516105bb7fc0762
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sing-box/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index 8aaad03e860e..46bd8a367379 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -5,7 +5,7 @@
   coreutils,
   cronet-go,
   fetchFromGitHub,
-  go,
+  stdenv,
   installShellFiles,
   nixosTests,
   stdenvNoCC,
@@ -116,7 +116,7 @@ buildGoModule (finalAttrs: {
     install -Dm444 release/config/sing-box-split-dns.xml $out/share/dbus-1/system.d/sing-box-split-dns.conf
   ''
   + lib.optionalString (withNaiveOutbound && !withStaticCronet) ''
-    ln -s "${cronet-go}/lib/${go.GOOS}_${go.GOARCH}/libcronet.so" "$out/lib/"
+    ln -s "${cronet-go}/lib/${stdenv.hostPlatform.go.GOOS}_${stdenv.hostPlatform.go.GOARCH}/libcronet.so" "$out/lib/"
   '';
 
   passthru = {
