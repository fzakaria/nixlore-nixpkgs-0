From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] clickhouse: update.sh: Paginate GitHub tags API to find LTS releases
Date: Wed, 04 Mar 2026 01:38:18 +0000
Message-ID: <496435.patch.bfcea2b238a1@nixpkgs.nixlore.dev>
In-Reply-To: <496435@nixpkgs.nixlore.dev>
References: <496435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496435/commits/bfcea2b238a1fd8dc161b6f0f6919734dc2b6dcd
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/update.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/update.sh b/pkgs/by-name/cl/clickhouse/update.sh
index 7ca2b419d322..6aed2d646818 100755
--- a/pkgs/by-name/cl/clickhouse/update.sh
+++ b/pkgs/by-name/cl/clickhouse/update.sh
@@ -15,9 +15,11 @@ echoerr "Working on $fname"
 shift
 
 # Fetch latest tags from the repo, leave only stable and lts, use version sort in reverse order.
-all_tags=$(curl -L -s ${GITHUB_TOKEN:+-u ":${GITHUB_TOKEN}"} https://api.github.com/repos/ClickHouse/ClickHouse/tags \
+all_tags=$({ for page in 1 2 3; do
+               curl -L -s ${GITHUB_TOKEN:+-u ":${GITHUB_TOKEN}"} "https://api.github.com/repos/ClickHouse/ClickHouse/tags?per_page=100&page=$page"
+             done; } \
            | jq -r '.[].name | select(test("-(stable|lts)$"))' \
-           | sort -Vr)
+           | sort -Vr | uniq)
 
 # Fail if no tags found
 if [[ -z "$all_tags" ]]; then
