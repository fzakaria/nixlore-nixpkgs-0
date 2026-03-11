From: "rachitvrma" <rachitve6h2g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feedo: init at 1.1.31
Date: Wed, 11 Mar 2026 14:53:08 +0000
Message-ID: <498901.patch.cf48a0997316@nixpkgs.nixlore.dev>
In-Reply-To: <498901@nixpkgs.nixlore.dev>
References: <498901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498901/commits/cf48a099731642bab28bde079791c1215a5bd326
X-GitHub-Login: rachitvrma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add feedo, a beautiful terminal RSS reader built in Rust.

Homepage: https://github.com/ricardodantas/feedo
---
 maintainers/maintainer-list.nix   |  5 +++++
 pkgs/by-name/fe/feedo/package.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/fe/feedo/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index efa1c334af24..7392bf4b75cc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22234,6 +22234,11 @@
     github = "DaRacci";
     githubId = 90304606;
   };
+  rachitvrma = {
+    name = "Rachit Kumar Verma";
+    github = "rachitvrma";
+    githubId = 155641117;
+  };
   RadxaYuntian = {
     # This is the work account for @MakiseKurisu
     name = "ZHANG Yuntian";
diff --git a/pkgs/by-name/fe/feedo/package.nix b/pkgs/by-name/fe/feedo/package.nix
new file mode 100644
index 000000000000..6d7df50a6b2b
--- /dev/null
+++ b/pkgs/by-name/fe/feedo/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+  writableTmpDirAsHomeHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "feedo";
+  version = "1.1.31";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-GMXCvKJcz4uowsphCaSTPdp1ijBlP2Oxpqlph7VX6hw=";
+  };
+
+  cargoHash = "sha256-SdN6R7TAdG086VsBSQRnxkgjYrTyQ1oT0zPgEmElAJc=";
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  meta = {
+    description = "Terminal RSS Reader";
+    homepage = "https://github.com/ricardodantas/feedo";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ rachitvrma ];
+  };
+})
