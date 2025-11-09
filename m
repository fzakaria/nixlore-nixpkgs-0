From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fan2go: 0.10.0 -> 0.11.1
Date: Sun, 09 Nov 2025 13:26:58 +0000
Message-ID: <460051.patch.85d662cec221@nixpkgs.nixlore.dev>
In-Reply-To: <460051@nixpkgs.nixlore.dev>
References: <460051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460051/commits/85d662cec2217234c64c94c889ef382c98b61073
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/markusressel/fan2go/releases
---
 pkgs/by-name/fa/fan2go/lazy-binding.patch | 18 ------------------
 pkgs/by-name/fa/fan2go/package.nix        | 10 ++++------
 2 files changed, 4 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/fa/fan2go/lazy-binding.patch

diff --git a/pkgs/by-name/fa/fan2go/lazy-binding.patch b/pkgs/by-name/fa/fan2go/lazy-binding.patch
deleted file mode 100644
index fc5d07fd2e1d..000000000000
--- a/pkgs/by-name/fa/fan2go/lazy-binding.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/Makefile b/Makefile
-index c92df71..724911a 100644
---- a/Makefile
-+++ b/Makefile
-@@ -10,11 +10,12 @@ DATE       ?= $(shell date -u -d @${SOURCE_DATE_EPOCH} +"%Y-%m-%dT%H:%M:%SZ")
- VERSION    ?= 0.10.0
- 
- test:   ## Run all tests
--	@go clean --testcache && go test -v ./...
-+	@go clean --testcache && go test -ldflags -extldflags=-Wl,-z,lazy -v ./...
- 
- build:  ## Builds the CLI
- 	@go build ${GO_FLAGS} \
- 	-ldflags "-w -s \
-+	-extldflags=-Wl,-z,lazy \
- 	-X ${NAME}/cmd/global.Version=${VERSION} \
- 	-X ${PACKAGE}/cmd/global.Version=${VERSION} \
- 	-X ${NAME}/cmd/global.Commit=${GIT_REV} \
diff --git a/pkgs/by-name/fa/fan2go/package.nix b/pkgs/by-name/fa/fan2go/package.nix
index 08c9ab25b497..7577677dc8d9 100644
--- a/pkgs/by-name/fa/fan2go/package.nix
+++ b/pkgs/by-name/fa/fan2go/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "fan2go";
-  version = "0.10.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "markusressel";
     repo = "fan2go";
     tag = version;
-    hash = "sha256-mLypuOGjYrXFf3BGCDggEDk1+PVx2CgsxAjZQ7uiSW0=";
+    hash = "sha256-CHBJhG10RD5rQW1SFk7ffV9M4t6LtJR6xQrw47KQzC0=";
     leaveDotGit = true;
     postFetch = ''
       cd $out
@@ -22,12 +22,10 @@ buildGoModule rec {
     '';
   };
 
-  vendorHash = "sha256-IJJTolpOtstVov8MNel6EOJqv1oCkTOTiPyW42ElQjc=";
+  vendorHash = "sha256-BSZwvD9psXtSmoUPBxMVuvbcpqDSpFEKVskJo05e4fo=";
 
   buildInputs = [ lm_sensors ];
 
-  patches = [ ./lazy-binding.patch ];
-
   postConfigure = ''
     substituteInPlace vendor/github.com/md14454/gosensors/gosensors.go \
       --replace-fail '"/etc/sensors3.conf"' '"${lib.getLib lm_sensors}/etc/sensors3.conf"'
@@ -41,7 +39,7 @@ buildGoModule rec {
   buildPhase = ''
     runHook preBuild
 
-    make build GIT_REV="$(cat GIT_REV)"
+    make build-no-nvml GIT_REV="$(cat GIT_REV)"
 
     dir="$GOPATH/bin"
     mkdir -p "$dir"
