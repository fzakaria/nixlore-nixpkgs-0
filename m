From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/clickhouse: tests: Increase Kafka memory
Date: Mon, 29 Sep 2025 20:05:18 +0000
Message-ID: <447286.patch.99fa42a62d68@nixpkgs.nixlore.dev>
In-Reply-To: <447286@nixpkgs.nixlore.dev>
References: <447286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447286/commits/99fa42a62d68f9073cbcb9b4ab812a36c303b77e
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/clickhouse/kafka.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/clickhouse/kafka.nix b/nixos/tests/clickhouse/kafka.nix
index 65dbd98be96f..71f0df3c0530 100644
--- a/nixos/tests/clickhouse/kafka.nix
+++ b/nixos/tests/clickhouse/kafka.nix
@@ -99,6 +99,8 @@ in
       };
 
       systemd.services.apache-kafka.serviceConfig.StateDirectory = "apache-kafka";
+
+      virtualisation.memorySize = 1024 * 2;
     };
   };
 
