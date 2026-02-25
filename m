From: "Frank Plowman" <post@frankplowman.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: Don't rely on file extension to identify dynamic libraries
Date: Wed, 25 Feb 2026 14:22:31 +0000
Message-ID: <494046.patch.1ab4cd269c20@nixpkgs.nixlore.dev>
In-Reply-To: <494046@nixpkgs.nixlore.dev>
References: <494046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494046/commits/1ab4cd269c2025fe9222e7c0a306de263f5b45f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since a2e886428b4a52bd908a3eccd5c4a6f48993dccf, dynamic libraries are
copied rather than symlinked.  The issue is that not all dynamic
libraries follow the convention of ending in .dylib.  This patch
addresses this by implementing a more robust search for dynamic
libraries using `otool`.

Resolves #462923.

(cherry picked from commit 24c57a581ca1abc00020753efd5aecec05c8bf55)
---
 .../networking/browsers/firefox/wrapper.nix     | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index e3c1576d16d0..f705dd20cb79 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -407,10 +407,21 @@ let
           # Maybe related to how omni.ja file is mmapped into memory. See:
           # https://github.com/mozilla/gecko-dev/blob/b1662b447f306e6554647914090d4b73ac8e1664/modules/libjar/nsZipArchive.cpp#L204
           #
-          # The *.dylib files are copied, otherwise some basic functionality, e.g. Crypto API, is broken.
-          for file in $(find . -name "omni.ja" -o -name "*.dylib"); do
+          # Mach-O shared libraries must be copied, not symlinked, otherwise some
+          # functionality like the Crypto API and audio decoding is broken.
+          find . -type l -print0 |
+          while IFS= read -r -d "" file; do
+            case "$(basename "$file")" in
+              omni.ja)
+                ;;
+              *)
+                # Copy if the symlink resolves to a Mach-O dylib
+                otool -l "$file" 2>/dev/null | grep -q 'LC_ID_DYLIB' || continue
+                ;;
+            esac
+
             rm "$file"
-            cp "${browser}/${appPath}/$file" "$file"
+            cp "${browser}/${appPath}/''${file#./}" "$file"
           done
 
           # Copy any embedded .app directories; plugin-container fails to start otherwise.
