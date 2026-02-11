From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inspectrum: build on darwin
Date: Wed, 11 Feb 2026 00:36:42 +0000
Message-ID: <489260.patch.34b427571b68@nixpkgs.nixlore.dev>
In-Reply-To: <489260@nixpkgs.nixlore.dev>
References: <489260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489260/commits/34b427571b680719d6acf1098b3ed0fb1d4787d3
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inspectrum/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/inspectrum/package.nix b/pkgs/by-name/in/inspectrum/package.nix
index c84fea8d95a1..79e1b5602fe3 100644
--- a/pkgs/by-name/in/inspectrum/package.nix
+++ b/pkgs/by-name/in/inspectrum/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   gnuradioMinimal,
   thrift,
   fetchFromGitHub,
@@ -42,12 +43,16 @@ gnuradioMinimal.pkgs.mkDerivation rec {
     gnuradioMinimal.unwrapped.python.pkgs.thrift
   ];
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    ${stdenv.cc.targetPrefix}install_name_tool -change libliquid.dylib ${lib.getLib liquid-dsp}/lib/libliquid.dylib $out/bin/.inspectrum-wrapped
+  '';
+
   meta = {
     description = "Tool for analysing captured signals from sdr receivers";
     mainProgram = "inspectrum";
     homepage = "https://github.com/miek/inspectrum";
     maintainers = with lib.maintainers; [ mog ];
-    platforms = lib.platforms.linux;
+    platforms = with lib.platforms; linux ++ darwin;
     license = lib.licenses.gpl3Plus;
   };
 }
