From: "Rui Jiang" <me@ruijiang.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pihole-ftl: make list setup idempotent
Date: Wed, 12 Aug 2026 18:14:16 +0000
Message-ID: <551979.patch.b7d1324109a2@nixpkgs.nixlore.dev>
In-Reply-To: <551979@nixpkgs.nixlore.dev>
References: <551979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551979/commits/b7d1324109a26bb1a6534e39efb689f3ac06d8c6
X-GitHub-Login: ruiiiijiiiiang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../networking/pihole-ftl-setup-script.nix    | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/pihole-ftl-setup-script.nix b/nixos/modules/services/networking/pihole-ftl-setup-script.nix
index 8aa7761c3b26..966fc82a8b1f 100644
--- a/nixos/modules/services/networking/pihole-ftl-setup-script.nix
+++ b/nixos/modules/services/networking/pihole-ftl-setup-script.nix
@@ -41,7 +41,7 @@ in
   any_failed=0
 
   addList() {
-    local payload="$1" result type error
+    local payload="$1" result type id error
 
     echo "Adding list: $payload"
     type=$($jq -r '.type' <<< "$payload")
@@ -49,17 +49,25 @@ in
 
     error="$($jq '.error' <<< "$result")"
     if [[ "$error" != "null" ]]; then
-        echo "Error: $error"
-        any_failed=1
+      if $jq -e '
+        .error.key == "database_error"
+        and .error.hint == "The item is already present"
+      ' <<< "$result" > /dev/null; then
+        echo "List already present"
         return
+      fi
+
+      echo "Error: $error"
+      any_failed=1
+      return
     fi
 
     id="$($jq '.lists.[].id?' <<< "$result")"
     if [[ "$id" == "null" ]]; then
-        any_failed=1
-        error="$($jq '.processed.errors.[].error' <<< "$result")"
-        echo "Error: $error"
-        return
+      any_failed=1
+      error="$($jq '.processed.errors.[].error' <<< "$result")"
+      echo "Error: $error"
+      return
     fi
 
     echo "Added list ID $id: $result"
