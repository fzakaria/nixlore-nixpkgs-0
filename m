From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amazon-ssm-agent: fix cross
Date: Wed, 08 Apr 2026 23:56:07 +0000
Message-ID: <508117.patch.5a92f3d2b9c8@nixpkgs.nixlore.dev>
In-Reply-To: <508117@nixpkgs.nixlore.dev>
References: <508117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508117/commits/5a92f3d2b9c848dead3b0c0145043f993b7b4d0a
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-t-use-tool-to-generate-version-file.patch | 35 +++++++++++++++++++
 pkgs/by-name/am/amazon-ssm-agent/package.nix  | 13 +++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/am/amazon-ssm-agent/0001-makefile-don-t-use-tool-to-generate-version-file.patch

diff --git a/pkgs/by-name/am/amazon-ssm-agent/0001-makefile-don-t-use-tool-to-generate-version-file.patch b/pkgs/by-name/am/amazon-ssm-agent/0001-makefile-don-t-use-tool-to-generate-version-file.patch
new file mode 100644
index 000000000000..8f6b3befd7fb
--- /dev/null
+++ b/pkgs/by-name/am/amazon-ssm-agent/0001-makefile-don-t-use-tool-to-generate-version-file.patch
@@ -0,0 +1,35 @@
+From be3aca2216ecb4aab6d1e3c5e11ed621fd75691a Mon Sep 17 00:00:00 2001
+From: Winter M <winter@antithesis.com>
+Date: Wed, 8 Apr 2026 17:34:43 -0400
+Subject: [PATCH] makefile: don't use tool to generate version file
+
+---
+ makefile | 7 ++-----
+ 1 file changed, 2 insertions(+), 5 deletions(-)
+
+diff --git a/makefile b/makefile
+index fa3e0943..d3bc479e 100644
+--- a/makefile
++++ b/makefile
+@@ -118,10 +118,7 @@ pre-build:
+ 	$(COPY) $(GO_SPACE)/seelog_windows.xml.template $(GO_SPACE)/bin/
+ 	$(COPY) $(GO_SPACE)/agent/integration-cli/integration-cli.json $(GO_SPACE)/bin/
+ 
+-	@echo "Regenerate version file during pre-release"
+-# Remove overrides for GOARCH and GOOS when invoking 'go run', since we want the local host's settings
+-	GOARCH= GOOS= go run $(GO_SPACE)/agent/version/versiongenerator/version-gen.go
+-	$(COPY) $(GO_SPACE)/VERSION $(GO_SPACE)/bin/
++	echo -e 'package version\nconst Version = "@VERSION@"' > $(GO_SPACE)/agent/version/version.go
+ 
+ # General build recipe. Defaults to generating a linux/amd64 non-PIE build, but can be overriden
+ # by setting appropriate variables.
+@@ -493,4 +490,4 @@ argot-check:
+ 	$(GO_SPACE)/Tools/src/run_argot.sh
+ 
+ argot-update:
+-	$(GO_SPACE)/Tools/src/run_argot.sh "true"
+\ No newline at end of file
++	$(GO_SPACE)/Tools/src/run_argot.sh "true"
+-- 
+2.53.0
+
diff --git a/pkgs/by-name/am/amazon-ssm-agent/package.nix b/pkgs/by-name/am/amazon-ssm-agent/package.nix
index 3520e90d7610..2f0306c72c98 100644
--- a/pkgs/by-name/am/amazon-ssm-agent/package.nix
+++ b/pkgs/by-name/am/amazon-ssm-agent/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   darwin,
   fetchFromGitHub,
+  substitute,
   coreutils,
   unixtools,
   util-linux,
@@ -60,6 +61,18 @@ buildGoModule (finalAttrs: {
     # They used constants from another package that I couldn't figure
     # out how to resolve, so hardcoded the constants.
     ./0002-version-gen-don-t-use-unnecessary-constants.patch
+
+    # They run a tool on the build platform in a way that isn't quite
+    # compatible with cross (`go run`). Simplest thing is to just make
+    # the file with a hardcoded value, as we already have it from attrs.
+    (substitute {
+      src = ./0001-makefile-don-t-use-tool-to-generate-version-file.patch;
+      substitutions = [
+        "--subst-var-by"
+        "VERSION"
+        finalAttrs.version
+      ];
+    })
   ];
 
   nativeBuildInputs = [
