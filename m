From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] yosys-ghdl: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:41:45 +0000
Message-ID: <600708.patch.dd5d8d6765f1@nixpkgs.nixlore.dev>
In-Reply-To: <600708@nixpkgs.nixlore.dev>
References: <600708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600708/commits/dd5d8d6765f1e4be9f9596553cdc211732b5a97e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yosys-ghdl/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/yo/yosys-ghdl/package.nix b/pkgs/by-name/yo/yosys-ghdl/package.nix
index 9445a95be302..f624587b32f0 100644
--- a/pkgs/by-name/yo/yosys-ghdl/package.nix
+++ b/pkgs/by-name/yo/yosys-ghdl/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation {
   # need libghdl > 6.0.0.
   patches = [ ./yosys-0.71.patch ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     yosys
     readline
@@ -35,6 +38,11 @@ stdenv.mkDerivation {
     pkg-config
   ];
 
+  makeFlags = [
+    "GHDL=${lib.getExe ghdl}"
+    "YOSYS_CONFIG=${lib.getExe' yosys "yosys-config"}"
+  ];
+
   doCheck = true;
   installPhase = ''
     mkdir -p $out/share/yosys/plugins
