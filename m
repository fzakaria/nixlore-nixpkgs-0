From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/immich: grant postgres superuser to immich role
Date: Sun, 18 Oct 2026 12:43:00 +0000
Message-ID: <575596.patch.898f642fcfe9@nixpkgs.nixlore.dev>
In-Reply-To: <575596@nixpkgs.nixlore.dev>
References: <575596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575596/commits/898f642fcfe9d17c2c99ae185e5ae2926ab4b56a
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a shared postgres instance, Immich recommends giving its user superuser. Without it, restoring backups fail with 'ERROR:  must be able to SET ROLE "postgres"'.
---
 nixos/modules/services/web-apps/immich.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 933c8b1682cb..72dad63b6335 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -314,6 +314,7 @@ in
           name = cfg.database.user;
           ensureDBOwnership = true;
           ensureClauses.login = true;
+          ensureClauses.superuser = true;
         }
       ];
       extensions = ps: [
