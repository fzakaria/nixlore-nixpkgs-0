From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatterino2: unpin boost
Date: Fri, 26 Sep 2025 17:31:36 +0000
Message-ID: <446410.patch.71e426216032@nixpkgs.nixlore.dev>
In-Reply-To: <446410@nixpkgs.nixlore.dev>
References: <446410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446410/commits/71e42621603202e767cf52cb6e0d5855be56c8ad
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatterino2/package.nix | 88 ++++++++++++-------------
 1 file changed, 42 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/ch/chatterino2/package.nix b/pkgs/by-name/ch/chatterino2/package.nix
index ac8e02141c46..bd4e9cfc18a1 100644
--- a/pkgs/by-name/ch/chatterino2/package.nix
+++ b/pkgs/by-name/ch/chatterino2/package.nix
@@ -3,55 +3,51 @@
   callPackage,
   fetchFromGitHub,
   gitUpdater,
-  boost186,
 }:
 
-(callPackage ./common.nix {
-  boost = boost186;
-}).overrideAttrs
-  (
-    finalAttrs: _: {
-      pname = "chatterino2";
-      version = "2.5.4";
+(callPackage ./common.nix { }).overrideAttrs (
+  finalAttrs: _: {
+    pname = "chatterino2";
+    version = "2.5.4";
 
-      src = fetchFromGitHub {
-        owner = "Chatterino";
-        repo = "chatterino2";
-        tag = "v${finalAttrs.version}";
-        hash = "sha256-eozT3Lfra4i+q3pCxH0Z1v/3Y/FB5yJc/88tA90hTzI=";
-        fetchSubmodules = true;
-        leaveDotGit = true;
-        postFetch = ''
-          git -C $out rev-parse --short HEAD > $out/GIT_HASH
-          find "$out" -name .git -print0 | xargs -0 rm -rf
-        '';
-      };
+    src = fetchFromGitHub {
+      owner = "Chatterino";
+      repo = "chatterino2";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-eozT3Lfra4i+q3pCxH0Z1v/3Y/FB5yJc/88tA90hTzI=";
+      fetchSubmodules = true;
+      leaveDotGit = true;
+      postFetch = ''
+        git -C $out rev-parse --short HEAD > $out/GIT_HASH
+        find "$out" -name .git -print0 | xargs -0 rm -rf
+      '';
+    };
 
-      passthru = {
-        buildChatterino = args: callPackage ./common.nix args;
-        updateScript = gitUpdater {
-          rev-prefix = "v";
-          ignoredVersions = "beta";
-        };
+    passthru = {
+      buildChatterino = args: callPackage ./common.nix args;
+      updateScript = gitUpdater {
+        rev-prefix = "v";
+        ignoredVersions = "beta";
       };
+    };
 
-      meta = {
-        description = "Chat client for Twitch chat";
-        mainProgram = "chatterino";
-        longDescription = ''
-          Chatterino is a chat client for Twitch chat. It aims to be an
-          improved/extended version of the Twitch web chat. Chatterino 2 is
-          the second installment of the Twitch chat client series
-          "Chatterino".
-        '';
-        homepage = "https://github.com/Chatterino/chatterino2";
-        changelog = "https://github.com/Chatterino/chatterino2/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-        license = lib.licenses.mit;
-        platforms = lib.platforms.unix;
-        maintainers = with lib.maintainers; [
-          supa
-          marie
-        ];
-      };
-    }
-  )
+    meta = {
+      description = "Chat client for Twitch chat";
+      mainProgram = "chatterino";
+      longDescription = ''
+        Chatterino is a chat client for Twitch chat. It aims to be an
+        improved/extended version of the Twitch web chat. Chatterino 2 is
+        the second installment of the Twitch chat client series
+        "Chatterino".
+      '';
+      homepage = "https://github.com/Chatterino/chatterino2";
+      changelog = "https://github.com/Chatterino/chatterino2/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+      license = lib.licenses.mit;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [
+        supa
+        marie
+      ];
+    };
+  }
+)
