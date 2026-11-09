From: "Jakob Mandery" <mandery@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/pihole-ftl: move log deleter condition to unitConfig
Date: Mon, 09 Nov 2026 20:49:57 +0000
Message-ID: <585685.patch.a569878970e0@nixpkgs.nixlore.dev>
In-Reply-To: <585685@nixpkgs.nixlore.dev>
References: <585685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585685/commits/a569878970e0bb0d528f1b55c8001eed3bd35884
X-GitHub-Login: Axerox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/networking/pihole-ftl.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
index 0441d2e50cbd..07d553393131 100644
--- a/nixos/modules/services/networking/pihole-ftl.nix
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -407,12 +407,12 @@ in
 
       pihole-ftl-log-deleter = mkIf cfg.queryLogDeleter.enable {
         description = "Pi-hole FTL DNS query log deleter";
+        # Avoid creating an empty database file if it doesn't yet exist
+        unitConfig.ConditionFileNotEmpty = cfg.settings.files.database;
         serviceConfig = {
           Type = "oneshot";
           User = cfg.user;
           Group = cfg.group;
-          # Avoid creating an empty database file if it doesn't yet exist
-          ConditionFileNotEmpty = cfg.settings.files.database;
           ExecStart =
             let
               days = toString cfg.queryLogDeleter.age;
