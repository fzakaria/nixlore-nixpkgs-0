From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.*: fix build with Darwin sandbox enabled
Date: Mon, 23 Feb 2026 03:02:04 +0000
Message-ID: <493203.patch.d1bcc8d9e8b8@nixpkgs.nixlore.dev>
In-Reply-To: <493203@nixpkgs.nixlore.dev>
References: <493203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493203/commits/d1bcc8d9e8b8c88662f633c719923edb5e734781
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-darwin.nix  | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 0c6c30554097..c6cc93310658 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -254,6 +254,14 @@ self: super:
     # Tests fail on macOS https://github.com/mrkkrp/zip/issues/112
     zip = dontCheck super.zip;
 
+    dap = super.dap.overrideAttrs (drv: {
+      __darwinAllowLocalNetworking = true;
+    });
+
+    essence-of-live-coding-warp = super.essence-of-live-coding-warp.overrideAttrs (drv: {
+      __darwinAllowLocalNetworking = true;
+    });
+
     http-streams = super.http-streams.overrideAttrs (drv: {
       __darwinAllowLocalNetworking = true;
     });
@@ -266,10 +274,22 @@ self: super:
       __darwinAllowLocalNetworking = true;
     });
 
+    jsaddle-warp = super.jsaddle-warp.overrideAttrs (drv: {
+      __darwinAllowLocalNetworking = true;
+    });
+
     openssl-streams = super.openssl-streams.overrideAttrs (drv: {
       __darwinAllowLocalNetworking = true;
     });
 
+    servant-auth-client = super.servant-auth-client.overrideAttrs (drv: {
+      __darwinAllowLocalNetworking = true;
+    });
+
+    servant-client = super.servant-client.overrideAttrs (drv: {
+      __darwinAllowLocalNetworking = true;
+    });
+
     snap = super.snap.overrideAttrs (drv: {
       __darwinAllowLocalNetworking = true;
     });
