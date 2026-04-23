From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-helm: fix build in Darwin sandbox
Date: Thu, 23 Apr 2026 18:12:57 +0000
Message-ID: <512854.patch.f59882096e06@nixpkgs.nixlore.dev>
In-Reply-To: <512854@nixpkgs.nixlore.dev>
References: <512854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512854/commits/f59882096e06dfbccc8ca0cbd788a9e5d45a991c
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/helm/default.nix       | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
index 66a2eb178b16..976dbf760db4 100644
--- a/pkgs/applications/networking/cluster/helm/default.nix
+++ b/pkgs/applications/networking/cluster/helm/default.nix
@@ -52,13 +52,27 @@ buildGoModule (finalAttrs: {
 
     # skipping version tests because they require dot git directory
     substituteInPlace cmd/helm/version_test.go \
-      --replace "TestVersion" "SkipVersion"
+      --replace-fail "TestVersion" "SkipVersion"
     # skipping plugin tests
     substituteInPlace cmd/helm/plugin_test.go \
-      --replace "TestPluginDynamicCompletion" "SkipPluginDynamicCompletion" \
-      --replace "TestLoadPlugins" "SkipLoadPlugins"
+      --replace-fail "TestPluginDynamicCompletion" "SkipPluginDynamicCompletion" \
+      --replace-fail "TestLoadPlugins" "SkipLoadPlugins"
     substituteInPlace cmd/helm/helm_test.go \
-      --replace "TestPluginExitCode" "SkipPluginExitCode"
+      --replace-fail "TestPluginExitCode" "SkipPluginExitCode"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # skipping as test fails in sandbox
+    substituteInPlace cmd/helm/dependency_build_test.go \
+      --replace-fail "TestDependencyBuildCmd" "SkipDependencyBuildCmd"
+    substituteInPlace cmd/helm/dependency_update_test.go \
+      --replace-fail "TestDependencyUpdateCmd" "SkipDependencyUpdateCmd"
+    # skipping as test fails in sandbox
+    substituteInPlace cmd/helm/install_test.go \
+      --replace-fail "TestInstall" "SkipInstall"
+    # skipping as test fails in sandbox
+    substituteInPlace cmd/helm/pull_test.go \
+      --replace-fail "TestPullCmd" "SkipPullCmd" \
+      --replace-fail "TestPullWithCredentialsCmd" "SkipPullWithCredentialsCmd"
   '';
 
   nativeBuildInputs = [ installShellFiles ];
