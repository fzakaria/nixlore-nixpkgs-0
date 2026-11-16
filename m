From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grype: 0.120.0 -> 0.121.3
Date: Mon, 16 Nov 2026 08:41:55 +0000
Message-ID: <588930.patch.a7ffdc168246@nixpkgs.nixlore.dev>
In-Reply-To: <588930@nixpkgs.nixlore.dev>
References: <588930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588930/commits/a7ffdc16824649344e5d47604c8880fa987a2071
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-test_helpers-redact-support-nix.patch  | 17 ++++++++---------
 pkgs/by-name/gr/grype/package.nix               |  7 +++----
 2 files changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/gr/grype/0001-test_helpers-redact-support-nix.patch b/pkgs/by-name/gr/grype/0001-test_helpers-redact-support-nix.patch
index ced2da593b8d..3ce72229ebb2 100644
--- a/pkgs/by-name/gr/grype/0001-test_helpers-redact-support-nix.patch
+++ b/pkgs/by-name/gr/grype/0001-test_helpers-redact-support-nix.patch
@@ -1,19 +1,18 @@
 diff --git a/grype/presenter/internal/test_helpers.go b/grype/presenter/internal/test_helpers.go
-index 2bfafbc2..6e70ed87 100644
 --- a/grype/presenter/internal/test_helpers.go
 +++ b/grype/presenter/internal/test_helpers.go
 @@ -1,6 +1,7 @@
  package internal
- 
+
  import (
 +	"os"
  	"regexp"
  	"testing"
- 
-@@ -92,8 +93,21 @@ func Redact(s []byte) []byte {
- 	cycloneDxBomRefPattern := regexp.MustCompile(`[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}`)
- 	tempDirPattern := regexp.MustCompile(`/tmp/[^"]+`)
+
+@@ -115,8 +116,21 @@ func Redact(s []byte) []byte {
  	macTempDirPattern := regexp.MustCompile(`/var/folders/[^"]+`)
+ 	// json-escaped windows paths (e.g. "C:\\Users\\...\\Temp\\...")
+ 	windowsTempDirPattern := regexp.MustCompile(`[A-Za-z]:\\\\[^"]+`)
 +	// nix build dir isn't always /build so we'll identify it by $TMP
 +	nixDir := os.Getenv("TMP")
 +	if nixDir == "" {
@@ -27,9 +26,9 @@ index 2bfafbc2..6e70ed87 100644
 +		pattern = "/" + pattern
 +	}
 +	nixBuildDirPattern := regexp.MustCompile(end + pattern)
- 
--	for _, pattern := range []*regexp.Regexp{serialPattern, rfc3339Pattern, refPattern, uuidPattern, cycloneDxBomRefPattern, tempDirPattern, macTempDirPattern} {
-+	for _, pattern := range []*regexp.Regexp{serialPattern, rfc3339Pattern, refPattern, uuidPattern, cycloneDxBomRefPattern, tempDirPattern, macTempDirPattern, nixBuildDirPattern} {
+
+-	for _, pattern := range []*regexp.Regexp{serialPattern, rfc3339Pattern, refPattern, uuidPattern, cycloneDxBomRefPattern, tempDirPattern, macTempDirPattern, windowsTempDirPattern} {
++	for _, pattern := range []*regexp.Regexp{serialPattern, rfc3339Pattern, refPattern, uuidPattern, cycloneDxBomRefPattern, tempDirPattern, macTempDirPattern, windowsTempDirPattern, nixBuildDirPattern} {
  		s = pattern.ReplaceAll(s, []byte(""))
  	}
  	return s
diff --git a/pkgs/by-name/gr/grype/package.nix b/pkgs/by-name/gr/grype/package.nix
index 9cb65cbfdfd0..253c4bffe9a2 100644
--- a/pkgs/by-name/gr/grype/package.nix
+++ b/pkgs/by-name/gr/grype/package.nix
@@ -12,16 +12,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "grype";
-  version = "0.120.0";
+  version = "0.121.3";
 
-  # required for tests
   __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "grype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-95XfeVMOW5mHhW8mF6cvNgH2BrE8//F0DP5Vsm85PV4=";
+    hash = "sha256-iADG1fgB8wskTkNk63AwMJcWvMlGrDSDX4hwzCsLeyc=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -36,7 +35,7 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true;
 
-  vendorHash = "sha256-ayZna9aaRwlRq5Z2hviM0jxKA+XQkyVUlEFhZ0K1r5U=";
+  vendorHash = "sha256-Um+J7NWQYGoW36sMtQZTOuBiYaMnhw4lw8JgCefvfiM=";
 
   patches = [
     # several test golden files have unstable paths based on the platform
