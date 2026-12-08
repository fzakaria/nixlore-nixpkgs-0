From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ownserver: add version test
Date: Tue, 08 Dec 2026 17:23:51 +0000
Message-ID: <599498.patch.a9a4d4d7931b@nixpkgs.nixlore.dev>
In-Reply-To: <599498@nixpkgs.nixlore.dev>
References: <599498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599498/commits/a9a4d4d7931b8062cbd05e49867d6afbdaa44a3c
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/ownserver/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/ownserver/package.nix b/pkgs/by-name/ow/ownserver/package.nix
index 4ee452b05dd2..6e4928ea7fc5 100644
--- a/pkgs/by-name/ow/ownserver/package.nix
+++ b/pkgs/by-name/ow/ownserver/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  testers,
   nix-update-script,
 }:
 
@@ -36,7 +37,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # `proxy_client::fetch_token_test` spins up a warp server during `cargo test`.
   __darwinAllowLocalNetworking = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      version = "${finalAttrs.meta.mainProgram} ${finalAttrs.version}";
+    };
+  };
 
   meta = {
     description = "Expose your local game server to the Internet";
