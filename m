From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kyverno-chainsaw: 0.2.14 -> 0.2.15
Date: Mon, 18 May 2026 07:47:02 +0000
Message-ID: <521477.patch.6ef0c354a281@nixpkgs.nixlore.dev>
In-Reply-To: <521477@nixpkgs.nixlore.dev>
References: <521477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521477/commits/6ef0c354a281eb08203b55a0f988757372095d6f
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go-1.26-testdeps-modulepath.patch             | 15 ---------------
 pkgs/by-name/ky/kyverno-chainsaw/package.nix      |  8 +++-----
 2 files changed, 3 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/ky/kyverno-chainsaw/go-1.26-testdeps-modulepath.patch

diff --git a/pkgs/by-name/ky/kyverno-chainsaw/go-1.26-testdeps-modulepath.patch b/pkgs/by-name/ky/kyverno-chainsaw/go-1.26-testdeps-modulepath.patch
deleted file mode 100644
index 37089cc80a60..000000000000
--- a/pkgs/by-name/ky/kyverno-chainsaw/go-1.26-testdeps-modulepath.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/pkg/runner/internal/test_deps.go b/pkg/runner/internal/test_deps.go
-index f7728f3..90dbca5 100644
---- a/pkg/runner/internal/test_deps.go
-+++ b/pkg/runner/internal/test_deps.go
-@@ -41,6 +41,10 @@ func (*TestDeps) ImportPath() string {
- 	return ""
- }
- 
-+func (*TestDeps) ModulePath() string {
-+	return ""
-+}
-+
- func (*TestDeps) StartTestLog(w io.Writer) {}
- 
- func (*TestDeps) StopTestLog() error {
diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
index e72190d0e071..21170b28911d 100644
--- a/pkgs/by-name/ky/kyverno-chainsaw/package.nix
+++ b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
@@ -10,18 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kyverno-chainsaw";
-  version = "0.2.14";
+  version = "0.2.15";
 
   src = fetchFromGitHub {
     owner = "kyverno";
     repo = "chainsaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wHwjcpcum3ByBGYUxJ38Qi0RliQUmAIBYmE7t3gEonI=";
+    hash = "sha256-BULaac8UBF6pX7EWDKY3MFJjEEk1e5fJzTAahp/IRjs=";
   };
 
-  patches = [ ./go-1.26-testdeps-modulepath.patch ];
-
-  vendorHash = "sha256-lG+odKD1TGQ7GTh/y9ogREtY59T8fvN/6FyKsdgsU0M=";
+  vendorHash = "sha256-DTFtbinBKWmtkbCr9+j3md00tCR9Dh2i+15NvxHjuEw=";
 
   subPackages = [ "." ];
 
