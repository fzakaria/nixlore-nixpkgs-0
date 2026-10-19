From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] portmaster: fix installCheckPhase
Date: Mon, 19 Oct 2026 13:09:37 +0000
Message-ID: <575990.patch.1fa0b5dac4c4@nixpkgs.nixlore.dev>
In-Reply-To: <575990@nixpkgs.nixlore.dev>
References: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990/commits/1fa0b5dac4c4b7f10f597e05b9f3f8ba1c5b1a5d
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The check that assets.zip contains no data/ directory could never
  fail: set -e ignores a pipeline negated with `!`. Run it in a
  subshell, whose failure does stop the build.
- Save the listing of assets.zip to a file and grep that. grep -q exits
  at the first match, so when SIGPIPE isn't ignored, unzip can be
  killed, and pipefail then fails the check, or makes the negated one
  pass despite a match.
- Use unzip from nativeInstallCheckInputs instead of interpolating the
  host package, which also pulled the host unzip into cross builds.
- Don't print the matching binary "line" of the desktop app.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/po/portmaster/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
index 223547eb24ed..8037afe48841 100644
--- a/pkgs/by-name/po/portmaster/package.nix
+++ b/pkgs/by-name/po/portmaster/package.nix
@@ -254,13 +254,15 @@ buildGoModule (finalAttrs: {
     runHook preInstallCheck
 
     $out/bin/portmaster-core version | grep -F 'Portmaster ${version}'
-    ${lib.getExe unzip} -tq $out/lib/portmaster/portmaster.zip
-    ${lib.getExe unzip} -tq $out/lib/portmaster/assets.zip
-    ${lib.getExe unzip} -Z1 $out/lib/portmaster/portmaster.zip | grep -Fx index.html
-    ${lib.getExe unzip} -Z1 $out/lib/portmaster/assets.zip | grep -q '^img/flags/'
-    ! ${lib.getExe unzip} -Z1 $out/lib/portmaster/assets.zip | grep -q '^data/'
+    unzip -tq $out/lib/portmaster/portmaster.zip
+    unzip -tq $out/lib/portmaster/assets.zip
+    unzip -Z1 $out/lib/portmaster/portmaster.zip | grep -Fx index.html
+    unzip -Z1 $out/lib/portmaster/assets.zip > assets.list
+    grep -q '^img/flags/' assets.list
+    # A negated command doesn't trigger set -e, but a failing subshell does.
+    (! grep -q '^data/' assets.list)
     test -x $out/lib/portmaster/portmaster
-    grep -aF \
+    grep -qaF \
       '${libayatana-appindicator}/lib/libayatana-appindicator3.so.1' \
       $out/lib/portmaster/portmaster
 
