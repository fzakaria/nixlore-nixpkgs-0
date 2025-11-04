From: "Ngoc Nguyen" <baongoc124@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-language-server: fix build failure
Date: Tue, 04 Nov 2025 10:41:48 +0000
Message-ID: <458418.patch.6a3480b06be2@nixpkgs.nixlore.dev>
In-Reply-To: <458418@nixpkgs.nixlore.dev>
References: <458418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458418/commits/6a3480b06be224cc4ac561b04c0bb36a93eaf085
X-GitHub-Login: baongoc124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-language-server/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docker-language-server/package.nix b/pkgs/by-name/do/docker-language-server/package.nix
index 06d64fb121dd..6c88af2649f5 100644
--- a/pkgs/by-name/do/docker-language-server/package.nix
+++ b/pkgs/by-name/do/docker-language-server/package.nix
@@ -26,8 +26,13 @@ buildGoModule rec {
 
   checkPhase = ''
     runHook preCheck
-    gotestsum -- $(go list ./... | grep -vE "e2e-tests|/buildkit$|/scout$") -timeout 30s -skip "TestCollectDiagnostics"
-    go test $(go list ./... | grep e2e-tests) -timeout 120s -skip "TestPublishDiagnostics|TestHover"
+
+    # disable some tests because of sandbox
+    excludedPackages="e2e-tests|/buildkit$|/scout$"
+    packages=$(go list ./... | grep -vE "$excludedPackages")
+    gotestsum -- $packages -timeout 30s -skip "TestCollectDiagnostics|TestCompletion_ImageTags|TestInlayHint"
+    go test ./e2e-tests/... -timeout 120s -skip "TestPublishDiagnostics|TestHover"
+
     runHook postCheck
   '';
 
