From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-cpp: 1.23.0 -> 1.24.0, opentelemetry-proto: 1.7.0 -> 1.8.0
Date: Sat, 13 Dec 2025 00:04:51 +0000
Message-ID: <470295.patch.4c86238118d0@nixpkgs.nixlore.dev>
In-Reply-To: <470295@nixpkgs.nixlore.dev>
References: <470295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470295/commits/4c86238118d001bee2169d780767e82892653ae9
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/open-telemetry/opentelemetry-cpp/releases/tag/v1.24.0
---
 ...1-Disable-tests-requiring-network-access.patch |  9 ---------
 pkgs/by-name/op/opentelemetry-cpp/package.nix     | 15 +++++++++++----
 2 files changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch b/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch
index 5d8b4be59b5d..7a07185dd6da 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch
+++ b/pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch
@@ -47,15 +47,6 @@ index e8299202..19dbd7b1 100644
  {
    received_requests_.clear();
    curl::HttpClientSync http_client;
-@@ -495,7 +495,7 @@ TEST_F(BasicCurlHttpTests, GetBaseUri)
-             "http://127.0.0.1:31339/");
- }
- 
--TEST_F(BasicCurlHttpTests, SendGetRequestAsync)
-+TEST_F(BasicCurlHttpTests, DISABLED_SendGetRequestAsync)
- {
-   curl::HttpClient http_client;
- 
 @@ -570,7 +570,7 @@ TEST_F(BasicCurlHttpTests, SendGetRequestAsyncTimeout)
    }
  }
diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index 49e73751bb98..79679cb86cb9 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -21,19 +21,19 @@ let
   opentelemetry-proto = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-proto";
-    rev = "v1.7.0";
-    hash = "sha256-3SFf/7fStrglxcpwEya7hDp8Sr3wBG9OYyBoR78IUgs=";
+    rev = "v1.8.0";
+    hash = "sha256-5rNJDMjRFIOY/3j+PkAujbippBmxtAudU9busK0q8p0=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentelemetry-cpp";
-  version = "1.23.0";
+  version = "1.24.0";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-cpp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4SmKB2368I/2WTKYCqsZAAdkJygA15zCT+I7/RF8Knk=";
+    hash = "sha256-rVR8JWNoT5mxIgzynY8VzlZ4QxhWIEFBqogi+WFDcF0=";
   };
 
   patches = [
@@ -85,6 +85,13 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  # "--replace-fail" would normally be preferred, since it is better at
+  # highlighting obsolete/uneeded substitutions, but in this case
+  # "--replace-quiet" must be used.
+  # substituteInPlace with "--replace-fail" already fails if there is no
+  # substitution in at least one of the specified files. Below is applied to
+  # multiple files where some but not all of them match the substitution
+  # strings.
   postInstall = ''
     substituteInPlace $out/lib/cmake/opentelemetry-cpp/opentelemetry-cpp*-target.cmake \
       --replace-quiet "\''${_IMPORT_PREFIX}/include" "$dev/include"
