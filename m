From: "kimhappy" <babtul21@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp-terminal: preserve code signature on darwin
Date: Sun, 13 Sep 2026 18:03:20 +0000
Message-ID: <562967.patch.6941a58e4802@nixpkgs.nixlore.dev>
In-Reply-To: <562967@nixpkgs.nixlore.dev>
References: <562967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562967/commits/6941a58e4802977ca5cb6208407737eca6f8c1d2
X-GitHub-Login: kimhappy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fixup phase rewrites the shebang of Contents/Resources/bin/oz inside
the signed Warp.app bundle, which invalidates the code signature seal.
macOS then refuses to launch the app, reporting that it is damaged and
should be moved to the Trash.

Disable patchShebangs for the darwin derivation. /bin/bash always exists
on darwin, so the substitution serves no purpose there.
---
 pkgs/by-name/wa/warp-terminal/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index 657a967a7f18..dfcfe9450d30 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -110,6 +110,11 @@ let
     # Warp.dmg is APFS formatted, which is unsupported by undmg
     nativeBuildInputs = [ _7zz ];
 
+    # Warp.app ships signed and notarized. Rewriting the shebang of
+    # Contents/Resources/bin/oz breaks the code signature seal, so macOS
+    # refuses to launch the app. /bin/bash always exists on darwin anyway.
+    dontPatchShebangs = true;
+
     installPhase = ''
       runHook preInstall
 
