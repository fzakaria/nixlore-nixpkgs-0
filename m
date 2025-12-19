From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vector: Tweak journald/clickhouse test to check the absence of zero results instead
Date: Fri, 19 Dec 2025 17:47:20 +0000
Message-ID: <472460.patch.68333d091ea4@nixpkgs.nixlore.dev>
In-Reply-To: <472460@nixpkgs.nixlore.dev>
References: <472460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472460/commits/68333d091ea4c63347e06cbb6ce7139487d63cb5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes small race-condition between database being ready and Vector being
able to log into it and then the result number changing

(cherry picked from commit b330f72bafdc5734c336ca456ecf9bca1155a98e)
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
