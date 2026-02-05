From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nodejsInstallExecutabled: Improve structuresAttrs support
Date: Thu, 05 Feb 2026 01:27:29 +0000
Message-ID: <487096.patch.2ac63f61bfce@nixpkgs.nixlore.dev>
In-Reply-To: <487096@nixpkgs.nixlore.dev>
References: <487096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487096/commits/2ac63f61bfce328534a65561e44a40ad406b799a
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just use concatTo
---
 pkgs/by-name/no/nodejsInstallExecutables/hook.sh | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/no/nodejsInstallExecutables/hook.sh b/pkgs/by-name/no/nodejsInstallExecutables/hook.sh
index ab2a8e372da4..760da631cd40 100644
--- a/pkgs/by-name/no/nodejsInstallExecutables/hook.sh
+++ b/pkgs/by-name/no/nodejsInstallExecutables/hook.sh
@@ -5,15 +5,10 @@ nodejsInstallExecutables() {
 
     local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' package.json)"
 
-    # Based on code from Python's buildPythonPackage wrap.sh script, for
-    # supporting both the case when makeWrapperArgs is an array and a
-    # IFS-separated string.
-    #
-    # TODO: remove the string branch when __structuredAttrs are used.
-    if [[ "${makeWrapperArgs+defined}" == "defined" && "$(declare -p makeWrapperArgs)" =~ ^'declare -a makeWrapperArgs=' ]]; then
-        local -a user_args=("${makeWrapperArgs[@]}")
-    else
-        local -a user_args="(${makeWrapperArgs:-})"
+    local -a user_args=()
+
+    if [[ -v makeWrapperArgs ]]; then
+      concatTo user_args makeWrapperArgs
     fi
 
     while IFS=" " read -ra bin; do
