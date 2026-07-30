From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] repath-studio: fix update script
Date: Thu, 30 Jul 2026 08:16:45 +0000
Message-ID: <547350.patch.87deac41f781@nixpkgs.nixlore.dev>
In-Reply-To: <547350@nixpkgs.nixlore.dev>
References: <547350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547350/commits/87deac41f7810d56d2e65327d73d65e0fd40e98d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/re/repath-studio/pin-clojure.patch | 2 --
 pkgs/by-name/re/repath-studio/update.sh         | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/repath-studio/pin-clojure.patch b/pkgs/by-name/re/repath-studio/pin-clojure.patch
index 60cbc4435336..a5a160ab472f 100644
--- a/pkgs/by-name/re/repath-studio/pin-clojure.patch
+++ b/pkgs/by-name/re/repath-studio/pin-clojure.patch
@@ -1,5 +1,3 @@
-diff --git a/deps.edn b/deps.edn
-index 44a1116..d9944dd 100644
 --- a/deps.edn
 +++ b/deps.edn
 @@ -1,5 +1,6 @@
diff --git a/pkgs/by-name/re/repath-studio/update.sh b/pkgs/by-name/re/repath-studio/update.sh
index b0f2ef820ce4..b339fd9a6f72 100755
--- a/pkgs/by-name/re/repath-studio/update.sh
+++ b/pkgs/by-name/re/repath-studio/update.sh
@@ -57,7 +57,7 @@ cp deps.edn b/deps.edn
 
 # insert clojure dep at start of :deps map
 sed -i "0,/:deps {/s|:deps {|:deps {org.clojure/clojure {:mvn/version \"$clj_version\"}\n        |" b/deps.edn
-git --no-pager diff --no-index --no-prefix a/deps.edn b/deps.edn >"$PATCH_CLJ_FILE" || true
+diff -u --label=a/deps.edn --label=b/deps.edn a/deps.edn b/deps.edn >"$PATCH_CLJ_FILE" || true
 
 rm -rf a b
 
