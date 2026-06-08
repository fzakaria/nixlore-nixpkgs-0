From: "nakama" <git@nakama.mov>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pinentry_mac: 1.1.1.1 -> 1.3.1.1
Date: Mon, 08 Jun 2026 21:35:13 +0000
Message-ID: <529678.patch.dada0f0df541@nixpkgs.nixlore.dev>
In-Reply-To: <529678@nixpkgs.nixlore.dev>
References: <529678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529678/commits/dada0f0df5418786b5ec59bad5ea27a347856789
X-GitHub-Login: n4kama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gpg-error.m4 bundled in the GPGTools source is too old to locate libgpg-error via gpgrt-config (it only finds the now-deprecated gpg-error-config stub), which broke configure. Copy the updated macro from libgpg-error's dev output, mirroring the existing libassuan.m4 workaround in postPatch.

The macosx/*.xib UI sources are byte-identical between v1.1.1.1 and v1.3.1.1 (verified via the GitHub API), so the pregenerated nib files are intentionally kept as-is and no Xcode regeneration was required.

Also pick up maintainership of this previously-unmaintained package.

Assisted-by: Claude Code (Claude Opus 4.8, claude-opus-4-8)
---
 pkgs/tools/security/pinentry/mac.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
index 6b354ef48d23..f7cd652e0e73 100644
--- a/pkgs/tools/security/pinentry/mac.nix
+++ b/pkgs/tools/security/pinentry/mac.nix
@@ -17,13 +17,13 @@ stdenv.mkDerivation rec {
 
   # NOTE: Don't update manually. Use passthru.updateScript on a Mac with XCode
   # installed.
-  version = "1.1.1.1";
+  version = "1.3.1.1";
 
   src = fetchFromGitHub {
     owner = "GPGTools";
     repo = "pinentry";
     rev = "v${version}";
-    sha256 = "sha256-QnDuqFrI/U7aZ5WcOCp5vLE+w59LVvDGOFNQy9fSy70=";
+    sha256 = "sha256-iVd8Gy8XhQOHCSY7caP2QCgs/MufA+p9RN2pNilrJ9E=";
   };
 
   patches = [
@@ -37,6 +37,9 @@ stdenv.mkDerivation rec {
     chmod -R u+w macosx/*.nib
     # pinentry_mac requires updated macros to correctly detect v2 API support in libassuan 3.x.
     cp '${lib.getDev libassuan}/share/aclocal/libassuan.m4' m4/libassuan.m4
+    # Likewise, the bundled gpg-error.m4 is too old to detect libgpg-error via gpgrt-config
+    # (the gpg-error-config it falls back to is now a deprecated stub), so use the updated macro.
+    cp '${lib.getDev libgpg-error}/share/aclocal/gpg-error.m4' m4/gpg-error.m4
     substituteInPlace macosx/copyInfoPlist.sh \
       --replace-fail "/usr/libexec/PlistBuddy" "PlistBuddy"
   '';
@@ -102,6 +105,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     homepage = "https://github.com/GPGTools/pinentry";
     platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ n4kama ];
     mainProgram = "pinentry-mac";
   };
 }
