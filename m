From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/clickhouse: tests: ui: Increase memory for Java
Date: Thu, 27 Nov 2025 15:46:43 +0000
Message-ID: <465653.patch.8ccf988c1af9@nixpkgs.nixlore.dev>
In-Reply-To: <465653@nixpkgs.nixlore.dev>
References: <465653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465653/commits/8ccf988c1af90c35390049058a7bce41ec13919c
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/clickhouse/ui.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/clickhouse/ui.nix b/nixos/tests/clickhouse/ui.nix
index b49d8a8d8861..f6a645272856 100644
--- a/nixos/tests/clickhouse/ui.nix
+++ b/nixos/tests/clickhouse/ui.nix
@@ -16,6 +16,8 @@
         ...
       }:
       {
+        virtualisation.memorySize = 1024 * 2;
+
         environment.systemPackages =
           let
             clickhouseSeleniumScript =
