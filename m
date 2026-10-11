From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts/rebuild-amount.sh: fix platform list
Date: Sun, 11 Oct 2026 18:43:28 +0000
Message-ID: <572916.patch.34a38cf4e3ee@nixpkgs.nixlore.dev>
In-Reply-To: <572916@nixpkgs.nixlore.dev>
References: <572916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572916/commits/34a38cf4e3eeaf680428ab0f0e952c33e2ea21ef
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without thew change the script fails as:

```
$ ./maintainers/scripts/rebuild-amount.sh HEAD^
...
error: evaluation aborted with the following error message: 'unsupported system type: x86_64-darwin'
```

Let's use more modern darwin target,
---
 maintainers/scripts/rebuild-amount.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/rebuild-amount.sh b/maintainers/scripts/rebuild-amount.sh
index 1a5d3ac517ad..aacf770fd6c9 100755
--- a/maintainers/scripts/rebuild-amount.sh
+++ b/maintainers/scripts/rebuild-amount.sh
@@ -45,7 +45,7 @@ nixexpr() {
           lib = import $1/lib;
           hydraJobs = import $1/pkgs/top-level/release.nix
             # Compromise: accuracy vs. resources needed for evaluation.
-            { supportedSystems = cfg.systems or [ "x86_64-linux" "x86_64-darwin" ]; };
+            { supportedSystems = cfg.systems or [ "x86_64-linux" "aarch64-darwin" ]; };
           cfg = (import $1 {}).config.rebuild-amount or {};
 
           recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
