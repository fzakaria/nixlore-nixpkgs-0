From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildHomeAssistantComponent: restrict manifest locations we consider
Date: Sat, 09 Aug 2025 23:29:04 +0000
Message-ID: <432385.patch.843b710779a8@nixpkgs.nixlore.dev>
In-Reply-To: <432385@nixpkgs.nixlore.dev>
References: <432385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432385/commits/843b710779a81868bdb97e6f578d08661a40fc6f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A repo can contain many more manifest.json files, as demonstrated by the
hacs component.

Fixes: #429790
---
 .../manifest-requirements-check-hook.sh                   | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.sh b/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.sh
index cfe61f4308a6..3a96d75e2915 100644
--- a/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.sh
+++ b/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.sh
@@ -13,7 +13,13 @@ function manifestCheckPhase() {
         args+=" --ignore-version-requirement ${package}"
     done
 
-    readarray -d '' manifests < <(find . -type f -name "manifest.json" -print0)
+    readarray -d '' manifests < <(
+      find . -type f \( \
+        -path ./manifest.json \
+        -o -path './custom_components/*/manifest.json' \
+        -o -path './custom_components/*/integrations/*/manifest.json' \
+      \) -print0
+    )
 
     if [ "${#manifests[@]}" -gt 0 ]; then
         # shellcheck disable=SC2068
