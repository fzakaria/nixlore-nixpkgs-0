From: "Raj" <28287009+raj-magesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/services.mysql: Set default data directory for MySQL
Date: Thu, 13 Nov 2025 00:10:42 +0000
Message-ID: <461079.patch.d5c089423687@nixpkgs.nixlore.dev>
In-Reply-To: <461079@nixpkgs.nixlore.dev>
References: <461079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461079/commits/d5c0894236876dd5a304cd78e9b4269d2dec109d
X-GitHub-Login: raj-magesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description of `config.services.mysql.dataDir` describes the default as `/var/lib/mysql` but this isn't actually set in the option.
---
 nixos/modules/services/databases/mysql.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 3d65823c73d8..5850b85d7983 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -111,6 +111,7 @@ in
 
       dataDir = lib.mkOption {
         type = lib.types.path;
+        default = "/var/lib/mysql";
         example = "/var/lib/mysql";
         description = ''
           The data directory for MySQL.
