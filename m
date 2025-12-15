From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.libxml2: force rebuild for code signing issue
Date: Mon, 15 Dec 2025 21:13:01 +0000
Message-ID: <471151.patch.dd470b650f6c@nixpkgs.nixlore.dev>
In-Reply-To: <471151@nixpkgs.nixlore.dev>
References: <471151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471151/commits/dd470b650f6cf015fbdf4ac3998066f96a715a0b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes <https://hydra.nixos.org/build/315745363>.
---
 pkgs/development/libraries/libxml2/common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index 4b2f04bbc8f0..88751671c479 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -120,6 +120,13 @@ stdenv'.mkDerivation (finalAttrs: {
     moveToOutput lib/libxml2.a "$static"
   '';
 
+  # TODO: Drop this; works around code signing issue on `staging-next-25.11`.
+  rebuildHack =
+    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 && pythonSupport then
+      true
+    else
+      null;
+
   passthru = {
     inherit pythonSupport;
 
