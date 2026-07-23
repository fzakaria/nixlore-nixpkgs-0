From: "Zernix2077" <110056737+zernix2077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bat: fix escaping of shell settings values
Date: Thu, 23 Jul 2026 01:29:54 +0000
Message-ID: <544740.patch.4c8175371bbd@nixpkgs.nixlore.dev>
In-Reply-To: <544740@nixpkgs.nixlore.dev>
References: <544740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544740/commits/4c8175371bbd427f1ec08fc96faf752f76155b15
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit adc88786a16772b7a36e1c057222eee8b1845cee)
---
 nixos/modules/programs/bat.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/bat.nix b/nixos/modules/programs/bat.nix
index cbe6ac48e909..3ebc0424a3fd 100644
--- a/nixos/modules/programs/bat.nix
+++ b/nixos/modules/programs/bat.nix
@@ -8,6 +8,7 @@ let
   inherit (builtins) isList;
   inherit (lib)
     concatMapStrings
+    escapeShellArg
     literalExpression
     maintainers
     mapAttrs'
@@ -34,7 +35,7 @@ let
     else if isBool value then
       boolToString value
     else
-      toString value;
+      escapeShellArg (toString value);
 in
 {
   options.programs.bat = {
