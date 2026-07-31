From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] repath-studio: fix update script
Date: Fri, 31 Jul 2026 08:34:23 +0000
Message-ID: <547682.patch.933d0d216bd6@nixpkgs.nixlore.dev>
In-Reply-To: <547682@nixpkgs.nixlore.dev>
References: <547682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547682/commits/933d0d216bd624af9c086eab2daa8e69bab10994
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 87deac41f7810d56d2e65327d73d65e0fd40e98d)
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
 
