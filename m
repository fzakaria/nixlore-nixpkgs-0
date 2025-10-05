From: "sadorowo" <me@sador.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fix: add missing lib.escapeShellArg
Date: Sun, 05 Oct 2025 13:49:11 +0000
Message-ID: <448855.patch.63da2caa10ec@nixpkgs.nixlore.dev>
In-Reply-To: <448855@nixpkgs.nixlore.dev>
References: <448855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448855/commits/63da2caa10ec7ddbe3775b8db6fe826af0193489
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/invidious.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index 126dd1fab506..29ec8c8ef9b1 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -82,11 +82,11 @@ let
     ''
     # optional extra settings file
     + lib.optionalString (cfg.extraSettingsFile != null) ''
-      configParts+=("$(< ${cfg.extraSettingsFile})")
+      configParts+=("$(< ${lib.escapeShellArg cfg.extraSettingsFile})")
     ''
     # explicitly specified hmac key file
     + lib.optionalString (cfg.hmacKeyFile != null) ''
-      configParts+=("$(< ${cfg.hmacKeyFile})")
+      configParts+=("$(< ${lib.escapeShellArg cfg.hmacKeyFile})")
     ''
     # configure threads for secondary instances
     + lib.optionalString (scaleIndex > 0) ''
