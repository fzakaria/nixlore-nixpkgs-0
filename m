From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers/scripts/kde: hack around reuse hanging on kdenlive
Date: Sat, 01 Aug 2026 21:02:16 +0000
Message-ID: <548209.patch.9e4e8723477a@nixpkgs.nixlore.dev>
In-Reply-To: <548209@nixpkgs.nixlore.dev>
References: <548209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548209/commits/9e4e8723477ada07b9e7d9d9cf31fa28e82a6c7f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/kde/collect-licenses.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/scripts/kde/collect-licenses.sh b/maintainers/scripts/kde/collect-licenses.sh
index 87da901c255c..c5fb07054e79 100755
--- a/maintainers/scripts/kde/collect-licenses.sh
+++ b/maintainers/scripts/kde/collect-licenses.sh
@@ -25,6 +25,11 @@ for k in "${!sources[@]}"; do
     mkdir "$TMPDIR/$k"
     tar -C "$TMPDIR/$k" -xf "${sources[$k]}"
 
+    if [ "$k" == "kdenlive" ]; then
+        echo "[kdenlive] Applying horrible hack"
+        rm -rf "$TMPDIR/$k/"*"/data/lumas"
+    fi
+
     (cd "$TMPDIR/$k"; reuse lint --json) | jq --arg name "$k" '{$name: .summary.used_licenses | sort}' -c > "$TMPDIR/$k.json"
 done
 
