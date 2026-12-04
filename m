From: =?utf-8?q?Alexandru_Scvor=C8=9Bov?= <code@scvalex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] programs.starship: allow $STARSHIP_CONFIG to be a symlink in nushell integration
Date: Fri, 04 Dec 2026 13:46:33 +0000
Message-ID: <597508.patch.f84d423deebb@nixpkgs.nixlore.dev>
In-Reply-To: <597508@nixpkgs.nixlore.dev>
References: <597508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597508/commits/f84d423deebb3b88adb5b73ac5a579fe8f55a9ed
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/starship.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/starship.nix b/nixos/modules/programs/starship.nix
index 65fb1bd63e21..9c179547b1b9 100644
--- a/nixos/modules/programs/starship.nix
+++ b/nixos/modules/programs/starship.nix
@@ -195,7 +195,7 @@ in
     programs.nushell.interactiveShellInit = lib.mkIf cfg.enableNushellIntegration ''
       if $env.TERM? != "dumb" {
         let config = $env.STARSHIP_CONFIG? | default ($env.HOME | path join ".config/starship.toml")
-        if ($config | path type) != "file" {
+        if not (($config | path type) in ["file", "symlink"]) {
           $env.STARSHIP_CONFIG = "${settingsFile}"
         }
         use ${
