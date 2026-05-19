From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plezy: fix update script
Date: Tue, 19 May 2026 20:24:10 +0000
Message-ID: <522050.patch.0c0b64265744@nixpkgs.nixlore.dev>
In-Reply-To: <522050@nixpkgs.nixlore.dev>
References: <522050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522050/commits/0c0b642657446a026cbf4823030066ac448ee75b
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plezy/replace-sentry-fork.patch | 2 +-
 pkgs/by-name/pl/plezy/update.sh                 | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plezy/replace-sentry-fork.patch b/pkgs/by-name/pl/plezy/replace-sentry-fork.patch
index 7ea9482ccebf..36931c997186 100644
--- a/pkgs/by-name/pl/plezy/replace-sentry-fork.patch
+++ b/pkgs/by-name/pl/plezy/replace-sentry-fork.patch
@@ -3,7 +3,7 @@
 @@ -56,11 +56,7 @@
      git:
        url: https://github.com/edde746/background_downloader
-       ref: 1f42690
+       ref: 4c965996210e408465e3c8b66e63ab4a659a62f9
 -  sentry_flutter:
 -    git:
 -      url: https://github.com/edde746/sentry-dart
diff --git a/pkgs/by-name/pl/plezy/update.sh b/pkgs/by-name/pl/plezy/update.sh
index c7734d7b5353..4b9cb35c7572 100755
--- a/pkgs/by-name/pl/plezy/update.sh
+++ b/pkgs/by-name/pl/plezy/update.sh
@@ -35,7 +35,7 @@ patch -d "$workdir" -p1 < "$ROOT/replace-sentry-fork.patch"
 
 export PUB_CACHE="$workdir/.pub-cache"
 flutter --no-version-check config --no-analytics >/dev/null
-flutter --no-version-check pub --directory "$workdir" get
+(cd "$workdir" && flutter --no-version-check pub get)
 
 yq eval --output-format=json --prettyPrint "$workdir/pubspec.lock" > "$ROOT/pubspec.lock.json"
 
