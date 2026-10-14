From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/82] python3Packages.anki-mac-helper: fix version check
Date: Wed, 14 Oct 2026 12:58:21 +0000
Message-ID: <574002.patch.214beaa89c15@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/214beaa89c15b48eff42b3f613df6ff267058cb3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version in `pyproject.toml` does not match the Anki version.
---
 pkgs/development/python-modules/anki-mac-helper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/anki-mac-helper/default.nix b/pkgs/development/python-modules/anki-mac-helper/default.nix
index 9197c5e2cdad..376ad36d115d 100644
--- a/pkgs/development/python-modules/anki-mac-helper/default.nix
+++ b/pkgs/development/python-modules/anki-mac-helper/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
   # but targets the platform directly instead of universal binary + lipo.
   preBuild = ''
     swiftc \
-      -target ${stdenv.hostPlatform.darwinArch}-apple-macos11 \
+      -target ${stdenv.hostPlatform.swift.triple} \
       -emit-library \
       -module-name ankihelper \
       -O \
