From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sftool-gui: use system zstd
Date: Thu, 12 Nov 2026 02:56:44 +0000
Message-ID: <586997.patch.a63fefb9e3f0@nixpkgs.nixlore.dev>
In-Reply-To: <586997@nixpkgs.nixlore.dev>
References: <586997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586997/commits/a63fefb9e3f096e20adcefe91f7829ad8b78eb57
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sftool-gui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sf/sftool-gui/package.nix b/pkgs/by-name/sf/sftool-gui/package.nix
index 1f5e876ad3ba..e63976ac7852 100644
--- a/pkgs/by-name/sf/sftool-gui/package.nix
+++ b/pkgs/by-name/sf/sftool-gui/package.nix
@@ -11,6 +11,7 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   openssl,
+  zstd,
   nix-update-script,
   pkg-config,
   webkitgtk_4_1,
@@ -62,6 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     glib-networking # Most Tauri apps need networking
