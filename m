From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] clickhouse: update.sh: Handle missing -lts tags gracefully
Date: Wed, 04 Mar 2026 01:38:19 +0000
Message-ID: <496435.patch.00cf947564bd@nixpkgs.nixlore.dev>
In-Reply-To: <496435@nixpkgs.nixlore.dev>
References: <496435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496435/commits/00cf947564bd015aac62e68038af1c11ea95810f
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/update.sh | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clickhouse/update.sh b/pkgs/by-name/cl/clickhouse/update.sh
index 6aed2d646818..9f55634789b5 100755
--- a/pkgs/by-name/cl/clickhouse/update.sh
+++ b/pkgs/by-name/cl/clickhouse/update.sh
@@ -29,7 +29,11 @@ fi
 
 pname="clickhouse"
 if [[ "$fname" == *lts.nix ]]; then
-    all_tags=$(echo "$all_tags" | grep -- "-lts$")
+    all_tags=$(echo "$all_tags" | grep -- "-lts$" || true)
+    if [[ -z "$all_tags" ]]; then
+        echoerr "Error: no LTS tags found in fetched tags"
+        exit 1
+    fi
     pname="clickhouse-lts"
 fi
 
