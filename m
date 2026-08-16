From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: increase postgres max locks per transaction
Date: Sun, 16 Aug 2026 11:17:40 +0000
Message-ID: <553288.patch.7a70f11920fa@nixpkgs.nixlore.dev>
In-Reply-To: <553288@nixpkgs.nixlore.dev>
References: <553288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553288/commits/7a70f11920fac103252f666ec08916438448a8d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this is necessary since the PostgreSQL 17.6 update

(cherry picked from commit 917ec3b1c2817cbb949e16edda7ed0da0e2bacc6)
---
 nixos/modules/services/misc/gitlab/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/gitlab/default.nix b/nixos/modules/services/misc/gitlab/default.nix
index 81008a92d9e0..b66cd0bd188e 100644
--- a/nixos/modules/services/misc/gitlab/default.nix
+++ b/nixos/modules/services/misc/gitlab/default.nix
@@ -1285,6 +1285,8 @@ in
     services.postgresql = optionalAttrs databaseActuallyCreateLocally {
       enable = true;
       ensureUsers = singleton { name = cfg.databaseUsername; };
+      # With the PostgreSQL update to 17.6, the default was no longer enough.
+      settings.max_locks_per_transaction = lib.mkDefault 128;
     };
 
     # Enable rotation of log files
