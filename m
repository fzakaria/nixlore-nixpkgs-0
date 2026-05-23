From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivpn-service: fix quantum encryption
Date: Sat, 23 May 2026 20:54:29 +0000
Message-ID: <523464.patch.8b738b500c51@nixpkgs.nixlore.dev>
In-Reply-To: <523464@nixpkgs.nixlore.dev>
References: <523464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523464/commits/8b738b500c510abe1bb8c058982b87d940701b23
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.5 Flash
---
 pkgs/by-name/iv/ivpn-service/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
index ea75f4e1ccb9..8dca3e8ed377 100644
--- a/pkgs/by-name/iv/ivpn-service/package.nix
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -14,12 +14,16 @@
   gawk,
   util-linux,
   nix-update-script,
+  liboqs,
 }:
 buildGoModule (finalAttrs: {
   pname = "ivpn-service";
   version = "3.15.0";
 
-  buildInputs = [ wirelesstools ];
+  buildInputs = [
+    wirelesstools
+    liboqs
+  ];
   nativeBuildInputs = [ makeWrapper ];
 
   src = fetchFromGitHub {
@@ -59,6 +63,10 @@ buildGoModule (finalAttrs: {
       'dnscryptproxyBinPath = "${dnscrypt-proxy}/bin/dnscrypt-proxy"' \
       --replace-fail 'v2rayBinaryPath = path.Join(installDir, "v2ray/v2ray")' \
       'v2rayBinaryPath = "${v2ray}/bin/v2ray"'
+
+    substituteInPlace daemon/service/wgkeys/manager.go \
+      --replace-fail 'kemKeys.KemLibraryVersion = kemHelper.GetPublicKeyLiboqsVersion()' \
+      'kemKeys.KemLibraryVersion = "0.10.0"'
   '';
 
   ldflags = [
@@ -68,8 +76,17 @@ buildGoModule (finalAttrs: {
     "-X github.com/ivpn/desktop-app/daemon/version._time=1970-01-01"
   ];
 
+  postBuild = ''
+    $CC -Wall -O2 -pthread \
+        References/common/kem-helper/main.c \
+        References/common/kem-helper/base64.c \
+        -loqs -Wl,-z,stack-size=5242880 \
+        -o kem-helper
+  '';
+
   postInstall = ''
     mv $out/bin/{daemon,ivpn-service}
+    install -Dm755 kem-helper $out/kem/kem-helper
   '';
 
   postFixup = ''
