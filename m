From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vector: Tweak journald/clickhouse test to check the absence of zero results instead
Date: Thu, 18 Dec 2025 14:54:41 +0000
Message-ID: <472055.patch.b330f72bafdc@nixpkgs.nixlore.dev>
In-Reply-To: <472055@nixpkgs.nixlore.dev>
References: <472055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472055/commits/b330f72bafdc5734c336ca456ecf9bca1155a98e
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes small race-condition between database being ready and Vector being
able to log into it and then the result number changing
---
 nixos/tests/vector/journald-clickhouse.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/vector/journald-clickhouse.nix b/nixos/tests/vector/journald-clickhouse.nix
index 2cef987d5676..640fdf947ab3 100644
--- a/nixos/tests/vector/journald-clickhouse.nix
+++ b/nixos/tests/vector/journald-clickhouse.nix
@@ -199,11 +199,11 @@ in
         )
 
       clickhouse.fail(
-        "cat ${selectQuery} | clickhouse-client --user vector --password helloclickhouseworld | grep 2"
+        "cat ${selectQuery} | clickhouse-client --user vector --password helloclickhouseworld | grep -v 0"
       )
 
       clickhouse.wait_until_succeeds(
-        "cat ${selectQuery} | clickhouse-client --user grafana --password helloclickhouseworld2 | grep 2"
+        "cat ${selectQuery} | clickhouse-client --user grafana --password helloclickhouseworld2 | grep -v 0"
       )
     '';
 }
