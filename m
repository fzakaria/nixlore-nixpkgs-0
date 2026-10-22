From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powershell: fix build
Date: Thu, 22 Oct 2026 08:16:12 +0000
Message-ID: <577227.patch.06efaf795f33@nixpkgs.nixlore.dev>
In-Reply-To: <577227@nixpkgs.nixlore.dev>
References: <577227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577227/commits/06efaf795f33603b03e3a08775c930f38fc4a17c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powershell/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/po/powershell/package.nix b/pkgs/by-name/po/powershell/package.nix
index ef55c305e36d..288c1decade7 100644
--- a/pkgs/by-name/po/powershell/package.nix
+++ b/pkgs/by-name/po/powershell/package.nix
@@ -18,6 +18,7 @@
   common-updater-scripts,
   gnused,
   jq,
+  patchelf,
 }:
 
 let
@@ -53,6 +54,16 @@ stdenv.mkDerivation rec {
     makeWrapper
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
+    #FIXME: avoid pulling explicit patchelf after resolving https://github.com/NixOS/patchelf/pull/672
+    (patchelf.overrideAttrs (
+      finalAttrs: previousAttrs: {
+        version = "0.15.2";
+        src = fetchurl {
+          url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
+          hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+        };
+      }
+    ))
     autoPatchelfHook
   ];
 
