From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tarsum: fix module path to tarsum
Date: Mon, 01 Jun 2026 21:25:01 +0000
Message-ID: <526879.patch.8da4e076faba@nixpkgs.nixlore.dev>
In-Reply-To: <526879@nixpkgs.nixlore.dev>
References: <526879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526879/commits/8da4e076fabaa2c0bd303972dbaa184707eab2f8
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ff3098d3b2091db6c33ba441614b2098434b979)
---
 pkgs/build-support/docker/tarsum.go  | 5 ++---
 pkgs/build-support/docker/tarsum.nix | 5 +++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/docker/tarsum.go b/pkgs/build-support/docker/tarsum.go
index f91a90bdbdab..0edb1a95fce1 100644
--- a/pkgs/build-support/docker/tarsum.go
+++ b/pkgs/build-support/docker/tarsum.go
@@ -3,9 +3,8 @@ package main
 import (
 	"fmt"
 	"io"
-	"io/ioutil"
 	"os"
-	"github.com/docker/docker/pkg/tarsum"
+	"github.com/docker/docker/daemon/builder/remotecontext/tarsum"
 )
 
 func main() {
@@ -15,7 +14,7 @@ func main() {
 		os.Exit(1)
 	}
 
-	if _, err = io.Copy(ioutil.Discard, ts); err != nil {
+	if _, err = io.Copy(io.Discard, ts); err != nil {
 		fmt.Println(err)
 		os.Exit(1)
 	}
diff --git a/pkgs/build-support/docker/tarsum.nix b/pkgs/build-support/docker/tarsum.nix
index f97c7a2e113b..9358c571e94b 100644
--- a/pkgs/build-support/docker/tarsum.nix
+++ b/pkgs/build-support/docker/tarsum.nix
@@ -24,8 +24,9 @@ stdenv.mkDerivation {
     cp ${./tarsum.go} tarsum.go
     export GOPATH=$(pwd)
     export GOCACHE="$TMPDIR/go-cache"
-    mkdir -p src/github.com/docker/docker/pkg
-    ln -sT ${docker.moby-src}/pkg/tarsum src/github.com/docker/docker/pkg/tarsum
+    mkdir -p src/github.com/docker/docker/daemon/builder/remotecontext
+    # We need to drop the internal as otherwise go refuses to use it.
+    ln -sT ${docker.moby-src}/daemon/builder/remotecontext/internal/tarsum src/github.com/docker/docker/daemon/builder/remotecontext/tarsum
     go build
     runHook postBuild
   '';
