From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openspeedrun: fix build with system oniguruma
Date: Sun, 08 Nov 2026 18:03:17 +0000
Message-ID: <585027.patch.9c5ee0d3cc77@nixpkgs.nixlore.dev>
In-Reply-To: <585027@nixpkgs.nixlore.dev>
References: <585027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585027/commits/9c5ee0d3cc77ce41f89d81ccdf7d9351ae8aeef5
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openspeedrun/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openspeedrun/package.nix b/pkgs/by-name/op/openspeedrun/package.nix
index 34cfdd802cb3..bfe6838f0f10 100644
--- a/pkgs/by-name/op/openspeedrun/package.nix
+++ b/pkgs/by-name/op/openspeedrun/package.nix
@@ -6,6 +6,8 @@
   libxkbcommon,
   libGL,
   autoPatchelfHook,
+  pkg-config,
+  oniguruma,
   nix-update-script,
 }:
 
@@ -24,8 +26,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     autoPatchelfHook
+    pkg-config
   ];
 
+  buildInputs = [ oniguruma ];
+
   runtimeDependencies = [
     wayland
     libxkbcommon
