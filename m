From: "Nika Krasnova" <nika@nikableh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime-merge: fix external editor launches
Date: Sat, 03 Oct 2026 23:20:38 +0000
Message-ID: <569988.patch.05c514169760@nixpkgs.nixlore.dev>
In-Reply-To: <569988@nixpkgs.nixlore.dev>
References: <569988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569988/commits/05c51416976064d5fb24fb917b094e3e77b269be
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use PATH for helpers so launched editors do not inherit libredirect.

Assisted-by: Codex (GPT-6)
---
 .../sublime-merge/common.nix                  | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
index c82b02838e55..c618b52b17e2 100644
--- a/pkgs/applications/version-management/sublime-merge/common.nix
+++ b/pkgs/applications/version-management/sublime-merge/common.nix
@@ -16,10 +16,8 @@
   gtk3,
   cairo,
   pango,
-  libredirect,
   makeWrapper,
   wrapGAppsHook3,
-  pkexecPath ? "/run/wrappers/bin/pkexec",
   writeShellScript,
   common-updater-scripts,
   curl,
@@ -56,11 +54,6 @@ let
     curl
   ];
 
-  redirects = [
-    "/usr/bin/pkexec=${pkexecPath}"
-    "/bin/true=${coreutils}/bin/true"
-  ];
-
   binaryPackage = stdenv.mkDerivation rec {
     pname = "${pnameBase}-bin";
     version = buildVersion;
@@ -89,8 +82,13 @@ let
           $binary
       done
 
-      # Rewrite pkexec argument. Note that we cannot delete bytes in binary.
-      sed -i -e 's,/bin/cp\x00,cp\x00\x00\x00\x00\x00\x00,g' ${primaryBinary}
+      # Resolve helpers through PATH instead of preloading libredirect into
+      # child processes, which breaks Chromium-based editors. Keep the binary
+      # size unchanged by padding the shorter strings with null bytes.
+      sed -i \
+        -e 's,/bin/cp\x00,cp\x00\x00\x00\x00\x00\x00,g' \
+        -e 's,/bin/true\x00,true\x00\x00\x00\x00\x00\x00,g' \
+        ${primaryBinary}
 
       runHook postBuild
     '';
@@ -108,8 +106,7 @@ let
 
     postFixup = ''
       wrapProgram $out/${primaryBinary} \
-        --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
-        --set NIX_REDIRECTS ${builtins.concatStringsSep ":" redirects} \
+        --prefix PATH : "${lib.makeBinPath [ coreutils ]}" \
         --set LOCALE_ARCHIVE "${glibcLocales.out}/lib/locale/locale-archive" \
         "''${gappsWrapperArgs[@]}"
 
