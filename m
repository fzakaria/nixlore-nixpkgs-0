From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cassandra: enable strictDeps for cassandraEtc
Date: Sun, 16 Aug 2026 15:09:54 +0000
Message-ID: <553349.patch.7a33d0df10de@nixpkgs.nixlore.dev>
In-Reply-To: <553349@nixpkgs.nixlore.dev>
References: <553349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553349/commits/7a33d0df10dec0a1782315f3e453b89e6424b674
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just future proofing.
---
 nixos/modules/services/databases/cassandra.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
index c0822577c6d9..845cc2669555 100644
--- a/nixos/modules/services/databases/cassandra.nix
+++ b/nixos/modules/services/databases/cassandra.nix
@@ -69,6 +69,7 @@ let
     cassandraEnvPkg = "${cfg.package}/conf/cassandra-env.sh";
     cassandraLogbackConfig = pkgs.writeText "logback.xml" cfg.logbackConfig;
 
+    strictDeps = true;
     __structuredAttrs = true;
     inherit (cfg) extraEnvSh package;
 
