From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] buildHomeAssistantComponent: fix manifest file matching
Date: Mon, 23 Nov 2026 23:07:38 +0000
Message-ID: <592317.patch.95b92a26e2b9@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/95b92a26e2b99085bbdc4ef5ed3488b4e619091c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manifest-requirements-check-hook.sh                     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.sh b/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.sh
index 7bbf18628095..b7527ebea570 100644
--- a/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.sh
+++ b/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.sh
@@ -18,9 +18,9 @@ function manifestCheckPhase() {
 
     readarray -d '' manifests < <(
       find . -type f \( \
-        -path ./manifest.json \
-        -o -path './custom_components/*/manifest.json' \
-        -o -path './custom_components/*/integrations/*/manifest.json' \
+        -path './manifest.json' \
+        -o -regex './custom_components/[^/]+/manifest.json' \
+        -o -regex './custom_components/[^/]+/integrations/[^/]+/manifest.json' \
       \) -print0
     )
 
