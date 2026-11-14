From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apkscope: init at 0.9.2
Date: Sat, 14 Nov 2026 20:45:56 +0000
Message-ID: <588343.patch.0e349fd68adf@nixpkgs.nixlore.dev>
In-Reply-To: <588343@nixpkgs.nixlore.dev>
References: <588343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588343/commits/0e349fd68adffcf353fe488cbcc989faca19e6c5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Android reverse engineering for humans and AI agents

https://github.com/suffixing/apkscope
---
 pkgs/by-name/ap/apkscope/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ap/apkscope/package.nix

diff --git a/pkgs/by-name/ap/apkscope/package.nix b/pkgs/by-name/ap/apkscope/package.nix
new file mode 100644
index 000000000000..b5d7d5d01748
--- /dev/null
+++ b/pkgs/by-name/ap/apkscope/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "apkscope";
+  version = "0.9.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "suffixing";
+    repo = "apkscope";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mwVCiR9qn3rXmh4z/s199KO2v7uZL+Dr0rs88XmRV4o=";
+  };
+
+  cargoHash = "sha256-mHpaRapaGzfXUUpAWdxt/9SimNEAq80vGYo7rcZRndE=";
+
+  # The upstream vendor was generated on a non-Linux platform
+  buildNoDefaultFeatures = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Android reverse engineering for humans and AI agents";
+    homepage = "https://github.com/suffixing/apkscope";
+    changelog = "https://github.com/suffixing/apkscope/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "apkscope";
+  };
+})
