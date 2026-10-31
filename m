From: "xkeyC" <39891083+xkeyC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkProtonBinDerivation: re-apply wine.inf when the prefix version changes
Date: Sat, 31 Oct 2026 18:45:57 +0000
Message-ID: <581490.patch.2b15375a13dd@nixpkgs.nixlore.dev>
In-Reply-To: <581490@nixpkgs.nixlore.dev>
References: <581490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581490/commits/2b15375a13dd28631d2917dcfe59c80bec71b926
X-GitHub-Login: xkeyC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wineboot only re-applies wine.inf when its mtime differs from
.update-timestamp. Every file in the Nix store has the same mtime, so
upgraded prefixes never receive changes from wine.inf. For example,
dwproton 11.0-15 registers the SamSs service there. Without it lsass.exe
doesn't run, and ACE anti-cheat fails to load its driver.

Remove the timestamp when Proton sees a new prefix version. wineboot then
re-applies wine.inf, as it does on a normal install. Releases without a
proton script, such as compatibility tools other than Proton, are left
unchanged.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../special/mkprotonbinderivation.section.md    |  3 +++
 .../proton/mk-proton-bin-derivation.nix         | 17 +++++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/doc/build-helpers/special/mkprotonbinderivation.section.md b/doc/build-helpers/special/mkprotonbinderivation.section.md
index dda42d335311..e9d750c31a78 100644
--- a/doc/build-helpers/special/mkprotonbinderivation.section.md
+++ b/doc/build-helpers/special/mkprotonbinderivation.section.md
@@ -4,6 +4,9 @@
 
 The tool is installed into the `steamcompattool` output, which is what `programs.steam.extraCompatPackages` adds to Steam.
 The release for the host system is symlinked into it, except for `compatibilitytool.vdf`, which is copied so the name of the tool can be replaced with `steamDisplayName`.
+If the release has a `proton` script, `mkProtonBinDerivation` copies and patches it.
+The patched script makes Wine re-apply `wine.inf` when Proton upgrades a prefix to a new version, for example to register new services.
+Without the patch, Wine skips `wine.inf` on upgrades, because every file in the Nix store has the same modification time.
 
 `mkProtonBinDerivation` supports [fixed-point arguments](#chap-build-helpers-finalAttrs), and accepts all the attributes of `stdenvNoCC.mkDerivation`.
 
diff --git a/pkgs/build-support/proton/mk-proton-bin-derivation.nix b/pkgs/build-support/proton/mk-proton-bin-derivation.nix
index 4e1ee00d95cb..31bebabebdec 100644
--- a/pkgs/build-support/proton/mk-proton-bin-derivation.nix
+++ b/pkgs/build-support/proton/mk-proton-bin-derivation.nix
@@ -62,6 +62,10 @@ lib.extendMkDerivation {
         ln -s $src/* $steamcompattool
         rm $steamcompattool/compatibilitytool.vdf
         cp $src/compatibilitytool.vdf $steamcompattool
+        if [[ -f $src/proton ]]; then
+          rm $steamcompattool/proton
+          cp $src/proton $steamcompattool
+        fi
 
         runHook postInstall
       '';
@@ -69,6 +73,19 @@ lib.extendMkDerivation {
       preFixup = ''
         substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
           --replace-fail "$toolName" "$steamDisplayName"
+
+        # wineboot re-applies wine.inf when its mtime differs from .update-timestamp.
+        # Every file in the Nix store has the same mtime, so that never happens and
+        # upgraded prefixes miss anything new in wine.inf, such as new services.
+        # Removing the timestamp when the prefix version changes restores the behaviour
+        # of a normal install. Tools other than Proton don't ship a proton script.
+        if [[ -f $src/proton ]]; then
+          substituteInPlace "$steamcompattool/proton" \
+            --replace-fail "            self.upgrade_pfx(old_ver)" \
+                           "            self.upgrade_pfx(old_ver)
+                    if old_ver != CURRENT_PREFIX_VERSION and file_exists(self.prefix_dir + '.update-timestamp', follow_symlinks=False):
+                        os.remove(self.prefix_dir + '.update-timestamp')"
+        fi
       '';
 
       meta = {
