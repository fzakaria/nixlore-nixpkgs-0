From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aider-chat: update variants pname
Date: Thu, 17 Jul 2025 04:18:19 +0000
Message-ID: <425990.patch.d12371a51680@nixpkgs.nixlore.dev>
In-Reply-To: <425990@nixpkgs.nixlore.dev>
References: <425990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425990/commits/d12371a516806be2b160a626e2c9f998e54b0e54
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aider-chat/package.nix | 30 ++++++++++++++++----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 4f8c70aa4e9a..3cfc044433cf 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -222,15 +222,16 @@ let
     passthru = {
       withOptional =
         {
-          withPlaywright ? false,
-          withBrowser ? false,
-          withHelp ? false,
-          withBedrock ? false,
           withAll ? false,
+          withPlaywright ? withAll,
+          withBrowser ? withAll,
+          withHelp ? withAll,
+          withBedrock ? withAll,
           ...
         }:
         aider-chat.overridePythonAttrs (
           {
+            pname,
             dependencies,
             makeWrapperArgs,
             propagatedBuildInputs ? [ ],
@@ -238,20 +239,27 @@ let
           }:
 
           {
+            pname =
+              pname
+              + lib.optionalString withPlaywright "-playwright"
+              + lib.optionalString withBrowser "-browser"
+              + lib.optionalString withHelp "-help"
+              + lib.optionalString withBedrock "-bedrock";
+
             dependencies =
               dependencies
-              ++ lib.optionals (withAll || withPlaywright) aider-chat.optional-dependencies.playwright
-              ++ lib.optionals (withAll || withBrowser) aider-chat.optional-dependencies.browser
-              ++ lib.optionals (withAll || withHelp) aider-chat.optional-dependencies.help
-              ++ lib.optionals (withAll || withBedrock) aider-chat.optional-dependencies.bedrock;
+              ++ lib.optionals withPlaywright aider-chat.optional-dependencies.playwright
+              ++ lib.optionals withBrowser aider-chat.optional-dependencies.browser
+              ++ lib.optionals withHelp aider-chat.optional-dependencies.help
+              ++ lib.optionals withBedrock aider-chat.optional-dependencies.bedrock;
 
             propagatedBuildInputs =
               propagatedBuildInputs
-              ++ lib.optionals (withAll || withPlaywright) [ playwright-driver.browsers ];
+              ++ lib.optionals withPlaywright [ playwright-driver.browsers ];
 
             makeWrapperArgs =
               makeWrapperArgs
-              ++ lib.optionals (withAll || withPlaywright) [
+              ++ lib.optionals withPlaywright [
                 "--set"
                 "PLAYWRIGHT_BROWSERS_PATH"
                 "${playwright-driver.browsers}"
@@ -259,7 +267,7 @@ let
                 "PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS"
                 "true"
               ]
-              ++ lib.optionals (withAll || withHelp) [
+              ++ lib.optionals withHelp [
                 "--set"
                 "NLTK_DATA"
                 "${aider-nltk-data}"
