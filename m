From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] lib/strings/escapeShellArg: partially apply primops
Date: Sat, 24 Oct 2026 03:23:25 +0000
Message-ID: <578148.patch.1d5ab8a26e25@nixpkgs.nixlore.dev>
In-Reply-To: <578148@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148/commits/1d5ab8a26e258ccdd48d9ab9e75284c1faa80436
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 530ae26a1f78..18dd49604098 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1249,6 +1249,10 @@ rec {
     :::
   */
   escapeShellArg =
+    let
+      alreadyEscaped = match "[[:alnum:],._+:@%/-]+";
+      escapeQuotes = replaceString "'" "'\\''";
+    in
     arg:
     let
       string =
@@ -1260,10 +1264,7 @@ rec {
         # dependency on the entire original source.
         if isPath arg && !isStorePath arg then "${arg}" else toString arg;
     in
-    if match "[[:alnum:],._+:@%/-]+" string == null then
-      "'${replaceString "'" "'\\''" string}'"
-    else
-      string;
+    if alreadyEscaped string == null then "'${escapeQuotes string}'" else string;
 
   /**
     Quote all arguments that have special characters to be safely passed to the
