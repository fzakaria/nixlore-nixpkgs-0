From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchmtn: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:27:08 +0000
Message-ID: <552756.patch.512f945325fb@nixpkgs.nixlore.dev>
In-Reply-To: <552756@nixpkgs.nixlore.dev>
References: <552756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552756/commits/512f945325fb5aca6e69d5d941d96b4f3304769b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchmtn/builder.sh  | 2 +-
 pkgs/build-support/fetchmtn/default.nix | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchmtn/builder.sh b/pkgs/build-support/fetchmtn/builder.sh
index cace650df841..23ba381a4c33 100644
--- a/pkgs/build-support/fetchmtn/builder.sh
+++ b/pkgs/build-support/fetchmtn/builder.sh
@@ -8,7 +8,7 @@ fi
 echo "getting revision $selector";
 
 done=;
-for source in $dbs; do
+for source in "${dbs[@]}"; do
     if mtn pull --db "$cacheDB" "$source" "${branch}"; then
         revision="$(mtn --db "$cacheDB" au toposort $(mtn --db "$cacheDB" au select "$selector") | tail -1)";
         if [ -n "$revision" ]; then
diff --git a/pkgs/build-support/fetchmtn/default.nix b/pkgs/build-support/fetchmtn/default.nix
index 1332bace3b12..c9b1c88483b0 100644
--- a/pkgs/build-support/fetchmtn/default.nix
+++ b/pkgs/build-support/fetchmtn/default.nix
@@ -23,6 +23,9 @@ lib.fetchers.withNormalizedHash { } (
     builder = ./builder.sh;
     nativeBuildInputs = [ monotone ];
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     inherit outputHash outputHashAlgo;
     outputHashMode = "recursive";
 
