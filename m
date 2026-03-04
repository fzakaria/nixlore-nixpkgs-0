From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/cli: allow passing extra optionsFormat args
Date: Wed, 04 Mar 2026 13:06:53 +0000
Message-ID: <496558.patch.a28038584cf7@nixpkgs.nixlore.dev>
In-Reply-To: <496558@nixpkgs.nixlore.dev>
References: <496558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496558/commits/a28038584cf7054b6f05e40005ac61ae846dabaf
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new GNU command line format enforces `--long-option=value` rather than
`--long-option value` of the previous "GNU" command line format. It is quite
common for applications to not allow the `=` separator and you'd need to define
a custom format for each. Simply allow overriding the optionsFormat params so
that small deviations can be declared in a light-weight manner.
---
 lib/cli.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/lib/cli.nix b/lib/cli.nix
index 37f9e270a313..1a03d515e356 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -226,17 +226,21 @@
     :::
   */
   toCommandLineGNU =
-    {
+    args@{
       isLong ? optionName: builtins.stringLength optionName > 1,
       explicitBool ? false,
       formatArg ? lib.generators.mkValueStringDefault { },
+      ...
     }:
     let
-      optionFormat = optionName: {
-        option = if isLong optionName then "--${optionName}" else "-${optionName}";
-        sep = if isLong optionName then "=" else "";
-        inherit explicitBool formatArg;
-      };
+      optionFormat =
+        optionName:
+        {
+          option = if isLong optionName then "--${optionName}" else "-${optionName}";
+          sep = if isLong optionName then "=" else "";
+          inherit explicitBool formatArg;
+        }
+        // args;
     in
     lib.cli.toCommandLine optionFormat;
 
