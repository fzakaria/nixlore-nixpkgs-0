From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: read system config from /etc on Darwin
Date: Thu, 08 Oct 2026 01:49:54 +0000
Message-ID: <571580.patch.b57a95aba11e@nixpkgs.nixlore.dev>
In-Reply-To: <571580@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580/commits/b57a95aba11eb7bd966e8370f09d67ce89f57a60
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git on Darwin read its system config only from its own store path, so `/etc/gitconfig` and `/etc/gitattributes` had no effect.

The keychain default stays in `$out/etc/gitconfig` and includes `/etc/gitconfig` so the config can override it, as proposed by Apple for distributor defaults: https://lore.kernel.org/git/63687F17-1BC5-40B4-9708-EACFFEEFCB57@apple.com/

This changes nothing on Linux, since the git package ships no default settings. On Darwin, git now correctly reads `/etc`.

Fixes: https://github.com/NixOS/nixpkgs/issues/93784

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/release-notes/rl-2705.section.md |  8 ++++++++
 pkgs/by-name/gi/git/package.nix      | 21 +++++++++++++++++++--
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index da6ecd7939f6..5469939b0b5c 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -37,6 +37,14 @@
 
   See the [upstream changelog](https://github.com/aws/NitroTPM-Tools/blob/v2.0.0/CHANGELOG.md) for details.
 
+- `git` on Darwin now reads again {file}`/etc/gitconfig` and {file}`/etc/gitattributes`, the same as on Linux and as Apple's {command}`/usr/bin/git` does.
+  The macOS keychain stays the default credential helper. To undo that setting, set `credential.helper` to empty in your {file}`gitconfig`:
+
+  ```ini
+  [credential]
+    helper =
+  ```
+
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
 
diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 81c273c86107..043d087dff5c 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -53,6 +53,7 @@
   doInstallCheck ? !stdenv.hostPlatform.isDarwin, # extremely slow on darwin
   tests,
   testers,
+  runCommand,
   rustSupport ? lib.meta.availableOn stdenv.hostPlatform rustc,
   cargo,
   rustc,
@@ -254,7 +255,10 @@ stdenv.mkDerivation (finalAttrs: {
     "NO_INET_NTOP="
     "NO_INET_PTON="
   ]
-  ++ (if stdenv.hostPlatform.isDarwin then [ "NO_APPLE_COMMON_CRYPTO=1" ] else [ "sysconfdir=/etc" ])
+  ++ lib.optional stdenv.hostPlatform.isDarwin "NO_APPLE_COMMON_CRYPTO=1"
+  ++ [ "sysconfdir=/etc" ]
+  # Read the packaged defaults, which include /etc/gitconfig after them.
+  ++ lib.optional osxkeychainSupport "ETC_GITCONFIG=${placeholder "out"}/etc/gitconfig"
   ++ lib.optional (!withGettext) "NO_GETTEXT=YesPlease"
   ++ lib.optional withpcre2 "USE_LIBPCRE2=1"
   # git-gui refuses to start with the version of tk distributed with
@@ -467,11 +471,13 @@ stdenv.mkDerivation (finalAttrs: {
       ''
   )
   + lib.optionalString osxkeychainSupport ''
-    # enable git-credential-osxkeychain on darwin if desired (default)
+    # git reads this config file as its system config and /etc/gitconfig must be manually included
     mkdir -p $out/etc
     cat > $out/etc/gitconfig << EOF
     [credential]
       helper = osxkeychain
+    [include]
+      path = /etc/gitconfig
     EOF
   ''
   + ''
@@ -635,6 +641,17 @@ stdenv.mkDerivation (finalAttrs: {
         doInstallCheck = true;
       });
       buildbot-integration = nixosTests.buildbot;
+      system-config-paths =
+        runCommand "git-system-config-paths" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+          ''
+            export HOME=$TMPDIR
+            unset GIT_CONFIG_SYSTEM GIT_CONFIG_GLOBAL
+            [ "$(git var GIT_ATTR_SYSTEM)" = /etc/gitattributes ]
+            system_config=$(git var GIT_CONFIG_SYSTEM)
+            [ "$system_config" = /etc/gitconfig ] ||
+              [ "$(git config --file "$system_config" --get include.path)" = /etc/gitconfig ]
+            touch $out
+          '';
     }
     // lib.optionalAttrs svnSupport {
       git-svn-version = testers.testVersion {
