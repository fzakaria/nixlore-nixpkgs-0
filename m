From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waterfurnace_aurora: patch ccutrer-serialport for glibc 2.42
Date: Tue, 28 Jul 2026 01:47:10 +0000
Message-ID: <546517.patch.0c6a134a64ef@nixpkgs.nixlore.dev>
In-Reply-To: <546517@nixpkgs.nixlore.dev>
References: <546517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546517/commits/0c6a134a64efd7ec6ef09381d04d22c5599a00f4
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waterfurnace_aurora/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/wa/waterfurnace_aurora/package.nix b/pkgs/by-name/wa/waterfurnace_aurora/package.nix
index 48d2d2925f68..19b361fd5f50 100644
--- a/pkgs/by-name/wa/waterfurnace_aurora/package.nix
+++ b/pkgs/by-name/wa/waterfurnace_aurora/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  fetchpatch2,
   bundlerApp,
   bundlerUpdateScript,
+  defaultGemConfig,
 }:
 
 bundlerApp {
@@ -16,6 +18,19 @@ bundlerApp {
     "web_aid_tool"
   ];
 
+  gemConfig = defaultGemConfig // {
+    ccutrer-serialport = attrs: {
+      dontBuild = false;
+      patches = [
+        (fetchpatch2 {
+          name = "use-numeric-baud-rates.patch";
+          url = "https://github.com/ccutrer/ccutrer-serialport/commit/52f5c1cba94fe9453444baa79dd7c08b2efab8bf.patch?full_index=1";
+          hash = "sha256-KKH/RXhql/3jl3/xheZmQ16Rv1w0/AWV7WfCZQb1Xlk=";
+        })
+      ];
+    };
+  };
+
   passthru.updateScript = bundlerUpdateScript "waterfurnace_aurora";
 
   meta = {
