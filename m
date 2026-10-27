From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-pkgs: improve reproducibility
Date: Tue, 27 Oct 2026 07:48:57 +0000
Message-ID: <579573.patch.c11be1268705@nixpkgs.nixlore.dev>
In-Reply-To: <579573@nixpkgs.nixlore.dev>
References: <579573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579573/commits/c11be1268705637b386813df582eab77d234cc14
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-pkgs/fix-man-date.patch | 27 +++++++++++++++++++++
 pkgs/by-name/gi/git-pkgs/package.nix        |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-pkgs/fix-man-date.patch

diff --git a/pkgs/by-name/gi/git-pkgs/fix-man-date.patch b/pkgs/by-name/gi/git-pkgs/fix-man-date.patch
new file mode 100644
index 000000000000..94a08d614e74
--- /dev/null
+++ b/pkgs/by-name/gi/git-pkgs/fix-man-date.patch
@@ -0,0 +1,27 @@
+--- a/scripts/generate-man/main.go
++++ b/scripts/generate-man/main.go
+@@ -3,6 +3,7 @@
+ import (
+ 	"log"
+ 	"os"
++	"strconv"
+ 	"time"
+ 
+ 	"github.com/git-pkgs/git-pkgs/cmd"
+@@ -17,7 +18,14 @@ func main() {
+ 		log.Fatal(err)
+ 	}
+ 
+-	now := time.Now()
++	now := time.Now().UTC()
++	if epoch := os.Getenv("SOURCE_DATE_EPOCH"); epoch != "" {
++		seconds, err := strconv.ParseInt(epoch, 10, 64)
++		if err != nil {
++			log.Fatalf("invalid SOURCE_DATE_EPOCH: %v", err)
++		}
++		now = time.Unix(seconds, 0).UTC()
++	}
+ 	header := &doc.GenManHeader{
+ 		Title:   "GIT-PKGS",
+ 		Section: "1",
+
diff --git a/pkgs/by-name/gi/git-pkgs/package.nix b/pkgs/by-name/gi/git-pkgs/package.nix
index 201303ad3574..187459a0ec01 100644
--- a/pkgs/by-name/gi/git-pkgs/package.nix
+++ b/pkgs/by-name/gi/git-pkgs/package.nix
@@ -16,6 +16,8 @@ buildGoModule rec {
     hash = "sha256-riT+LhjO3VU9dAHpqoC94l/nP2FMlMrgOJyUflhSoNk=";
   };
 
+  patches = [ ./fix-man-date.patch ];
+
   vendorHash = "sha256-puxgPidpdjRlqTKa13VY6wUxbQcwkMSw69cFOM0HUqM=";
 
   subPackages = [ "." ];
