From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fish: prevent fish_indent from reading from config
Date: Tue, 18 Nov 2025 19:09:28 +0000
Message-ID: <462969.patch.4fc46a98a03b@nixpkgs.nixlore.dev>
In-Reply-To: <462969@nixpkgs.nixlore.dev>
References: <462969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462969/commits/4fc46a98a03b839a196fe8b94db003281f6be870
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 8f68306e07a1..e641167099be 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -26,13 +26,15 @@ let
 
   envInteractiveShellInit = pkgs.writeText "interactiveShellInit" cfge.interactiveShellInit;
 
+  # Need to use --no-config to prevent fish_indent from trying to read from config
+  # See https://github.com/fish-shell/fish-shell/issues/12079
   indentFishFile =
     name: text:
     pkgs.runCommand name {
       nativeBuildInputs = [ cfg.package ];
       inherit text;
       passAsFile = [ "text" ];
-    } "fish_indent < $textPath > $out";
+    } "fish --no-config -c 'fish_indent $textPath' > $out";
 
   sourceEnv =
     file:
