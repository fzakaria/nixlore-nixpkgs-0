From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] command-code: update to 1.15.0
Date: Mon, 03 Aug 2026 11:24:46 +0000
Message-ID: <548781.patch.e201bb149545@nixpkgs.nixlore.dev>
In-Reply-To: <548781@nixpkgs.nixlore.dev>
References: <548781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548781/commits/e201bb14954500d82aef949c3f9a0f5e1e31d416
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/command-code/package-lock.json | 4 ++--
 pkgs/by-name/co/command-code/package.json      | 4 ++--
 pkgs/by-name/co/command-code/update.sh         | 5 ++---
 3 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/command-code/package-lock.json b/pkgs/by-name/co/command-code/package-lock.json
index ce40d08b4938..5e60a68ff057 100644
--- a/pkgs/by-name/co/command-code/package-lock.json
+++ b/pkgs/by-name/co/command-code/package-lock.json
@@ -1,12 +1,12 @@
 {
   "name": "command-code",
-  "version": "1.9.0",
+  "version": "1.15.0",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "command-code",
-      "version": "1.9.0",
+      "version": "1.15.0",
       "license": "UNLICENSED",
       "dependencies": {
         "@ai-sdk/anthropic": "^3.0.77",
diff --git a/pkgs/by-name/co/command-code/package.json b/pkgs/by-name/co/command-code/package.json
index 26d32b68dacd..d6e5954632ab 100644
--- a/pkgs/by-name/co/command-code/package.json
+++ b/pkgs/by-name/co/command-code/package.json
@@ -1,6 +1,6 @@
 {
   "name": "command-code",
-  "version": "1.9.0",
+  "version": "1.15.0",
   "description": "Command Code, coding agent that continuously learns your coding taste. Best coding agent for open models.",
   "type": "module",
   "engines": {
@@ -114,4 +114,4 @@
     "test:e2e": "pnpm test:integration && pnpm test:non-interactive",
     "demo:stream": "CMD_TEST_INJECT_STREAM=1 CMD_TEST_INJECT_STREAM_CONTENT=huge CMD_TEST_INJECT_STREAM_TICK_MS=${TICK_MS:-120} node dist/index.mjs"
   }
-}
\ No newline at end of file
+}
diff --git a/pkgs/by-name/co/command-code/update.sh b/pkgs/by-name/co/command-code/update.sh
index 810900791e2b..9564ca18f1d6 100755
--- a/pkgs/by-name/co/command-code/update.sh
+++ b/pkgs/by-name/co/command-code/update.sh
@@ -9,9 +9,8 @@ trap 'rm -rf "$temporary_dir"' EXIT
 
 version="$(npm view command-code version)"
 npm pack --ignore-scripts --pack-destination "$temporary_dir" "command-code@$version" >/dev/null
-tar -xzf "$temporary_dir/command-code-$version.tgz" -C "$temporary_dir"
-jq 'del(.devDependencies)' "$temporary_dir/package/package.json" > "$temporary_dir/package.json"
-cp "$temporary_dir/package.json" "$package_dir/package.json"
+tar -xzf "$temporary_dir/command-code-$version.tgz" --to-stdout package/package.json |
+  jq 'del(.devDependencies)' > "$package_dir/package.json"
 
 cd "$package_dir"
 npm install \
