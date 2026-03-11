From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildHomeAssistantComponent: fix ignoreVersionRequirement
Date: Wed, 11 Mar 2026 06:12:04 +0000
Message-ID: <498733.patch.a186cd91b54a@nixpkgs.nixlore.dev>
In-Reply-To: <498733@nixpkgs.nixlore.dev>
References: <498733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498733/commits/a186cd91b54a718ce03b0aad3463c372ba20e513
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manifest-requirements-check-hook.sh                      | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.sh b/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.sh
index 3a96d75e2915..7bbf18628095 100644
--- a/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.sh
+++ b/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.sh
@@ -7,9 +7,12 @@ function manifestCheckPhase() {
     echo "Executing manifestCheckPhase"
     runHook preCheck
 
+    local -a ignoreVersionRequirementArray
+    concatTo ignoreVersionRequirementArray ignoreVersionRequirement
+
     args=""
     # shellcheck disable=SC2154
-    for package in "${ignoreVersionRequirement[@]}"; do
+    for package in "${ignoreVersionRequirementArray[@]}"; do
         args+=" --ignore-version-requirement ${package}"
     done
 
