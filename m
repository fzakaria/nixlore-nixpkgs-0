From: "Niclas Metschke" <niclas.metschke@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picotool: readd udev rules
Date: Sat, 21 Feb 2026 14:45:04 +0000
Message-ID: <492795.patch.0d50608a2fb3@nixpkgs.nixlore.dev>
In-Reply-To: <492795@nixpkgs.nixlore.dev>
References: <492795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492795/commits/0d50608a2fb3180592fac024c26823206c7308ee
X-GitHub-Login: nmetschke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picotool/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pi/picotool/package.nix b/pkgs/by-name/pi/picotool/package.nix
index c1051c67040c..f5085d2aebb7 100644
--- a/pkgs/by-name/pi/picotool/package.nix
+++ b/pkgs/by-name/pi/picotool/package.nix
@@ -34,6 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-DPICO_SDK_PATH=${pico-sdk}/lib/pico-sdk"
   ];
 
+  postInstall = ''
+    install -Dm444 ../udev/60-picotool.rules -t $out/etc/udev/rules.d
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
