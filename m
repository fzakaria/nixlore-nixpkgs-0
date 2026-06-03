From: "GregTao" <gregtaoo@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clashtui: install default configs
Date: Wed, 03 Jun 2026 16:48:04 +0000
Message-ID: <527656.patch.c145e25184fd@nixpkgs.nixlore.dev>
In-Reply-To: <527656@nixpkgs.nixlore.dev>
References: <527656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527656/commits/c145e25184fdfc8c7dfd719fc3ee41c27b4c91f3
X-GitHub-Login: GregTaoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex GPT-5.5
---
 pkgs/by-name/cl/clashtui/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cl/clashtui/package.nix b/pkgs/by-name/cl/clashtui/package.nix
index 72f331d38817..fc4a60849627 100644
--- a/pkgs/by-name/cl/clashtui/package.nix
+++ b/pkgs/by-name/cl/clashtui/package.nix
@@ -32,6 +32,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     versionCheckHook
   ];
 
+  # Copy the default configs so the mihomo/sing-box service can read.
+  postInstall = ''
+    mkdir -p $out/share/clashtui
+    cp -r contrib/default_configs $out/share/clashtui/default_configs
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
