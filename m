From: "RockWolf" <git@rockwolf.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nm-file-secret-agent: add `trim` option
Date: Sun, 08 Feb 2026 21:41:08 +0000
Message-ID: <488498.patch.03f292b398c3@nixpkgs.nixlore.dev>
In-Reply-To: <488498@nixpkgs.nixlore.dev>
References: <488498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488498/commits/03f292b398c3e72cb86f67d195c3e98444cc295a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `trim` option has been introduced in v1.2.0

https://git.hanse.de/lilly/nm-file-secret-agent/releases/tag/v1.2.0
(cherry picked from commit 04d2bad3cbaa6207f3f9b5060d3ba130c659f390)
---
 nixos/modules/services/networking/nm-file-secret-agent.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/networking/nm-file-secret-agent.nix b/nixos/modules/services/networking/nm-file-secret-agent.nix
index 7078b998d575..f1cac3dd279d 100644
--- a/nixos/modules/services/networking/nm-file-secret-agent.nix
+++ b/nixos/modules/services/networking/nm-file-secret-agent.nix
@@ -24,6 +24,7 @@ let
       // lib.optionalAttrs (i.matchSetting != null) {
         match_setting = i.matchSetting;
       }
+      // lib.optionalAttrs (i.trim != null) { trim = i.trim; }
     ) cfg.ensureProfiles.secrets.entries;
   };
   nmFileSecretAgentConfigFile = toml.generate "config.toml" nmFileSecretAgentConfig;
@@ -108,6 +109,11 @@ in
                 description = "file from which the secret value is read";
                 type = lib.types.str;
               };
+              trim = lib.mkOption {
+                description = "whether leading and trailing whitespace should be stripped from the files content before being passed to NetworkManager";
+                type = lib.types.nullOr lib.types.bool;
+                default = null;
+              };
             };
           }
         );
