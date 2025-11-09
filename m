From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ggshield: fix `meta.changelog`, remove `with lib;`
Date: Sun, 09 Nov 2025 16:16:52 +0000
Message-ID: <460093.patch.09d5435ac28d@nixpkgs.nixlore.dev>
In-Reply-To: <460093@nixpkgs.nixlore.dev>
References: <460093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460093/commits/09d5435ac28d37ee4ae8d25b90872b71fd03d2be
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ggshield/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/ggshield/default.nix b/pkgs/tools/security/ggshield/default.nix
index bbd189258bb0..1fb187fe69bb 100644
--- a/pkgs/tools/security/ggshield/default.nix
+++ b/pkgs/tools/security/ggshield/default.nix
@@ -81,12 +81,12 @@ python3.pkgs.buildPythonApplication rec {
     "test_get_file_sha_in_ref"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Tool to find and fix various types of hardcoded secrets and infrastructure-as-code misconfigurations";
     homepage = "https://github.com/GitGuardian/ggshield";
-    changelog = "https://github.com/GitGuardian/ggshield/blob/${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    changelog = "https://github.com/GitGuardian/ggshield/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
     mainProgram = "ggshield";
   };
 }
