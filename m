From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-proxy: fix tests with system aws-lc and sqlite
Date: Tue, 10 Nov 2026 20:53:35 +0000
Message-ID: <586388.patch.1c4b42f44f62@nixpkgs.nixlore.dev>
In-Reply-To: <586388@nixpkgs.nixlore.dev>
References: <586388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586388/commits/1c4b42f44f62e2e7c09ad4198ef07dfed52e04d7
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-proxy/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wl-proxy/package.nix b/pkgs/by-name/wl/wl-proxy/package.nix
index 9df2c83fd00d..66a038124427 100644
--- a/pkgs/by-name/wl/wl-proxy/package.nix
+++ b/pkgs/by-name/wl/wl-proxy/package.nix
@@ -6,6 +6,8 @@
   installShellFiles,
   nix-update-script,
   libdrm,
+  pkg-config,
+  aws-lc,
   sqlite,
 }:
 let
@@ -52,7 +54,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoCheckFlags = cargoFlags;
 
-  checkInputs = [ sqlite ];
+  nativeCheckInputs = [ pkg-config ];
+
+  checkInputs = [
+    aws-lc
+    sqlite
+  ];
 
   preCheck = ''
     export XDG_RUNTIME_DIR=$(mktemp -d)
