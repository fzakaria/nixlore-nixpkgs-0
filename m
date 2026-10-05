From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome: patch for flaky test
Date: Mon, 05 Oct 2026 23:25:16 +0000
Message-ID: <570666.patch.ba1ae023bcb3@nixpkgs.nixlore.dev>
In-Reply-To: <570666@nixpkgs.nixlore.dev>
References: <570666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570666/commits/ba1ae023bcb31e6ee3899538b75111badd7fd29f
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome/6221.patch  | 34 +++++++++++++++++++++++++++
 pkgs/by-name/na/navidrome/package.nix |  5 ++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/na/navidrome/6221.patch

diff --git a/pkgs/by-name/na/navidrome/6221.patch b/pkgs/by-name/na/navidrome/6221.patch
new file mode 100644
index 000000000000..f2f78079c40f
--- /dev/null
+++ b/pkgs/by-name/na/navidrome/6221.patch
@@ -0,0 +1,34 @@
+From 6f4b1279e20781f1271cf73a7fe85b74c6258958 Mon Sep 17 00:00:00 2001
+From: Deluan <deluan@navidrome.org>
+Date: Thu, 24 Sep 2026 21:57:45 -0400
+Subject: [PATCH] test(server): make the handleM3U spec independent of spec
+ order
+
+It relied on another spec having set auth.PublicTokenAuth, so it panicked whenever Ginkgo ran it first.
+---
+ server/public/handle_shares_test.go | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/server/public/handle_shares_test.go b/server/public/handle_shares_test.go
+index 1bf631fd453..4de2a75c18f 100644
+--- a/server/public/handle_shares_test.go
++++ b/server/public/handle_shares_test.go
+@@ -4,7 +4,9 @@ import (
+ 	"net/http"
+ 	"net/http/httptest"
+ 
++	"github.com/go-chi/jwtauth/v5"
+ 	"github.com/navidrome/navidrome/core"
++	"github.com/navidrome/navidrome/core/auth"
+ 	"github.com/navidrome/navidrome/model"
+ 	"github.com/navidrome/navidrome/tests"
+ 	. "github.com/onsi/ginkgo/v2"
+@@ -17,6 +19,7 @@ var _ = Describe("handleM3U", func() {
+ 	var pub *Router
+ 
+ 	BeforeEach(func() {
++		auth.PublicTokenAuth = jwtauth.New("HS256", []byte("test-secret"), nil)
+ 		ds = &tests.MockDataStore{}
+ 		shareRepo = &tests.MockShareRepo{}
+ 		ds.MockedShare = shareRepo
+
diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
index 47095b0a9066..604b63cc67c1 100644
--- a/pkgs/by-name/na/navidrome/package.nix
+++ b/pkgs/by-name/na/navidrome/package.nix
@@ -29,6 +29,11 @@ buildGo127Module (finalAttrs: {
     hash = "sha256-6667wi23YSPdF/LL5k7VmYEAM5rxQYjqlvAtg5vJzj4=";
   };
 
+  patches = [
+    # remove once version > 0.64.2
+    ./6221.patch
+  ];
+
   vendorHash = "sha256-/3NhF/OHDxWrciN5GdROiO1yhjjdm5F5ntW7h6tzFGc=";
 
   npmRoot = "ui";
