From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zls_0_17: init at 0.17.0
Date: Sun, 18 Oct 2026 21:02:30 +0000
Message-ID: <575750.patch.e63d3acbe89c@nixpkgs.nixlore.dev>
In-Reply-To: <575750@nixpkgs.nixlore.dev>
References: <575750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575750/commits/e63d3acbe89c1faa0ad6016aa0a725a18a4bf671
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/zls/default.nix   | 17 ++++++++++++++++
 pkgs/development/tools/zls/deps_0_17.nix | 25 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  1 +
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/tools/zls/deps_0_17.nix

diff --git a/pkgs/development/tools/zls/default.nix b/pkgs/development/tools/zls/default.nix
index 17ef99ff0ea5..714ee5eafdf4 100644
--- a/pkgs/development/tools/zls/default.nix
+++ b/pkgs/development/tools/zls/default.nix
@@ -4,6 +4,7 @@
   zig_0_14,
   zig_0_15,
   zig_0_16,
+  zig_0_17,
   fetchFromGitHub,
   callPackage,
 }:
@@ -84,4 +85,20 @@ lib.mapAttrs (_: extension: stdenv.mkDerivation (lib.extends common extension))
 
     nativeBuildInputs = [ zig_0_16 ];
   };
+
+  zls_0_17 = finalAttrs: {
+    version = "0.17.0";
+
+    src = fetchFromGitHub {
+      owner = "zigtools";
+      repo = "zls";
+      tag = finalAttrs.version;
+      fetchSubmodules = true;
+      hash = "sha256-T9M+HveJagHY6EMvwpwlF9TrxmliefkuZ0NZ5Z1Ar90=";
+    };
+
+    deps = callPackage ./deps_0_17.nix { };
+
+    nativeBuildInputs = [ zig_0_17 ];
+  };
 }
diff --git a/pkgs/development/tools/zls/deps_0_17.nix b/pkgs/development/tools/zls/deps_0_17.nix
new file mode 100644
index 000000000000..c2466dacdf6d
--- /dev/null
+++ b/pkgs/development/tools/zls/deps_0_17.nix
@@ -0,0 +1,25 @@
+{ linkFarm, fetchzip }:
+
+linkFarm "zig-packages" [
+  {
+    name = "known_folders-0.0.0-Fy-PJiDLAAB98m3uYUzatrTb2mO2fpvwx2zpSroEtfbO";
+    path = fetchzip {
+      url = "https://github.com/ziglibs/known-folders/archive/6da0d0c41b78b9ed2d34fa364fcb81b5ebece6c4.tar.gz";
+      hash = "sha256-F17Ivvsyyla2CBIh+kImc1O3AtD2yTDAGamzMVbVzuw=";
+    };
+  }
+  {
+    name = "diffz-0.0.1-G2tlISvOAQDORzPTSxDgiKwlHuADKeJMdJrw4kRfLufj";
+    path = fetchzip {
+      url = "https://github.com/ziglibs/diffz/archive/aac8aa99c436ab8277b0711922aad062c0167b12.tar.gz";
+      hash = "sha256-GQ4iCZSSpVvdDQteoi02keLSqSoDOSQPH8eihum++Z0=";
+    };
+  }
+  {
+    name = "lsp_kit-0.1.0-bi_PL9o2DADHS1PDra3MGz1MXnsboN_ewNvrc419z7Fb";
+    path = fetchzip {
+      url = "https://github.com/zigtools/lsp-kit/archive/3e1058db66079911fdde82f833fdce6856e0a706.tar.gz";
+      hash = "sha256-vsTBPP9Rf7xoVyGyi3+j9a03mLqU/gwrdDKIpFTH2v0=";
+    };
+  }
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95a65b32c145..e18efa5edd2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6715,6 +6715,7 @@ with pkgs;
     zls_0_14
     zls_0_15
     zls_0_16
+    zls_0_17
     ;
 
   # This should be kept updated to ensure the default zls version matches the default zig version.
