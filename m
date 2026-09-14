From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libghostty-vt: patch absolute paths to common tools
Date: Mon, 14 Sep 2026 13:22:36 +0000
Message-ID: <563205.patch.855ab729d4ad@nixpkgs.nixlore.dev>
In-Reply-To: <563205@nixpkgs.nixlore.dev>
References: <563205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563205/commits/855ab729d4ad8ade1f694d3250026a22345b3eb4
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libghostty-vt/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/li/libghostty-vt/package.nix b/pkgs/by-name/li/libghostty-vt/package.nix
index 7bef8ccb9122..a100e62c2607 100644
--- a/pkgs/by-name/li/libghostty-vt/package.nix
+++ b/pkgs/by-name/li/libghostty-vt/package.nix
@@ -60,6 +60,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ ];
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/build/LibtoolStep.zig \
+      --replace-fail /bin/cp cp \
+      --replace-fail /usr/bin/ranlib ranlib
+    substituteInPlace src/build/GhosttyLibVt.zig \
+      --replace-fail /bin/ln ln
+    substituteInPlace pkg/apple-sdk/native_link.zig \
+      --replace-fail /usr/bin/xcrun xcrun
+  '';
+
   dontSetZigDefaultFlags = true;
 
   zigBuildFlags = [
