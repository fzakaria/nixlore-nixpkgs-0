From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/clickhouse: tests: ui: Increase memory for Java
Date: Thu, 27 Nov 2025 16:23:59 +0000
Message-ID: <465666.patch.28924d48210f@nixpkgs.nixlore.dev>
In-Reply-To: <465666@nixpkgs.nixlore.dev>
References: <465666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465666/commits/28924d48210f6bb1e75d06da43b4b5317a4f626e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ccf988c1af90c35390049058a7bce41ec13919c)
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
