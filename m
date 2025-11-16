From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] swt: add binaryNativeCode for Darwin
Date: Sun, 16 Nov 2025 14:25:25 +0000
Message-ID: <462254.patch.7be3e730fdbd@nixpkgs.nixlore.dev>
In-Reply-To: <462254@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254/commits/7be3e730fdbdc9e186553c46637c5c40e846ae69
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixup to c26fd684d13e.
---
 pkgs/by-name/sw/swt/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
index e1b3e1ae9a77..ba3f00e5e95a 100644
--- a/pkgs/by-name/sw/swt/package.nix
+++ b/pkgs/by-name/sw/swt/package.nix
@@ -144,6 +144,10 @@ stdenv.mkDerivation (finalAttrs: {
       mpl20
     ];
     maintainers = [ ];
+    # The darwin src zip file holds simply a prebuilt swt.jar file
+    sourceProvenance = lib.optionals stdenv.hostPlatform.isDarwin [
+      lib.sourceTypes.binaryNativeCode
+    ];
     platforms = lib.attrNames finalAttrs.passthru.srcMetadataByPlatform;
     # Fails with: `java.nio.file.NoSuchFileException: ../swt.jar`
     broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
