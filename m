From: "ActuallyRuben" <ruben@actuallyruben.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hydra: fix invocations of runuser in hydra-init
Date: Fri, 30 Oct 2026 21:28:58 +0000
Message-ID: <581143.patch.d371847adf13@nixpkgs.nixlore.dev>
In-Reply-To: <581143@nixpkgs.nixlore.dev>
References: <581143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581143/commits/d371847adf138069ddd65a86f1e7cfb3e6dbe3da
X-GitHub-Login: ActuallyRuben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98215ce1d73f1afafcc94d54bfa1808365a27599)
---
 .../modules/services/continuous-integration/hydra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index f03b9c2c3240..260dbf191b32 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -359,8 +359,8 @@ in
 
         ${lib.optionalString haveLocalDB ''
           if ! [ -e ${baseDir}/.db-created ]; then
-            runuser -u ${config.services.postgresql.superUser} ${config.services.postgresql.package}/bin/createuser hydra
-            runuser -u ${config.services.postgresql.superUser} ${config.services.postgresql.package}/bin/createdb -O hydra hydra
+            runuser -u ${config.services.postgresql.superUser} -- ${config.services.postgresql.package}/bin/createuser hydra
+            runuser -u ${config.services.postgresql.superUser} -- ${config.services.postgresql.package}/bin/createdb -O hydra hydra
             touch ${baseDir}/.db-created
           fi
           echo "create extension if not exists pg_trgm" | runuser -u ${config.services.postgresql.superUser} -- ${config.services.postgresql.package}/bin/psql hydra
