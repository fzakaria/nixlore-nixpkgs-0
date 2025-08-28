From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rtl-sdr-*: add dev output
Date: Thu, 28 Aug 2025 00:43:44 +0000
Message-ID: <437733.patch.5209d1126ddd@nixpkgs.nixlore.dev>
In-Reply-To: <437733@nixpkgs.nixlore.dev>
References: <437733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437733/commits/5209d1126ddd0b950b84cb4030dc1d67be021059
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/rtl-sdr/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/radio/rtl-sdr/default.nix b/pkgs/applications/radio/rtl-sdr/default.nix
index b0eb6627d12d..0b5b550cb4e9 100644
--- a/pkgs/applications/radio/rtl-sdr/default.nix
+++ b/pkgs/applications/radio/rtl-sdr/default.nix
@@ -17,10 +17,17 @@ let
     }:
     stdenv.mkDerivation {
       inherit version pname src;
+
+      outputs = [
+        "out"
+        "dev"
+      ];
+
       nativeBuildInputs = [
         pkg-config
         cmake
       ];
+
       propagatedBuildInputs = [ libusb1 ];
 
       cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [
