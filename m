From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pi-coding-agent: remove unneeded patch for removed dep
Date: Thu, 05 Nov 2026 14:36:52 +0000
Message-ID: <583638.patch.97fada0b363d@nixpkgs.nixlore.dev>
In-Reply-To: <583638@nixpkgs.nixlore.dev>
References: <583638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583638/commits/97fada0b363d142197544c2119f9f1ff3f10e20f
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sandbox-runtime` was [removed upstream][1] and is in release v1.5.0
already.

[1]: https://github.com/earendil-works/pi/commit/b4c2e92acbecdab7a1ff1cc36bde92f3206f5ddd
---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index 9e20e5d555c6..7900d76461c5 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -92,13 +92,6 @@ buildNpmPackage (finalAttrs: {
 
     # Clean up now-dangling .bin symlinks
     find "$nm/.bin" -xtype l -delete
-  ''
-  + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
-    # Remove foreign Linux binaries that make audit-tmpdir try to inspect ELF
-    # RPATHs with patchelf
-    rm -rf \
-      "$nm/@anthropic-ai/sandbox-runtime/dist/vendor/seccomp" \
-      "$nm/@anthropic-ai/sandbox-runtime/vendor/seccomp"
   '';
 
   postFixup = ''
