From: "Schahin Rouhanizadeh" <schahin@rouhanizadeh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flyctl: fix reproducibility by extracting VCS info in postCheckout
Date: Tue, 23 Dec 2025 10:43:51 +0000
Message-ID: <473544.patch.607216fa1635@nixpkgs.nixlore.dev>
In-Reply-To: <473544@nixpkgs.nixlore.dev>
References: <473544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473544/commits/607216fa1635ba696ebb0f6966d31e209de4bd63
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyctl/package.nix      | 20 +++++++++++++-------
 pkgs/by-name/fl/flyctl/set-commit.patch | 10 ++++++++++
 2 files changed, 23 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/fl/flyctl/set-commit.patch

diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 4f2e9b5b1446..f302dbac2dd3 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -17,12 +17,15 @@ buildGoModule rec {
     owner = "superfly";
     repo = "flyctl";
     rev = "v${version}";
-    leaveDotGit = true;
-    hash = "sha256-hzKKCwGTaz1MFQ1+F9piNBnaEDZJwJqoerR1c/uzSsQ=";
+    postCheckout = ''
+      cd "$out"
+      git rev-parse HEAD > COMMIT
+    '';
+    hash = "sha256-sH2owlQOB2rRLSKbj6LWwQeuYJUjdqiDxCRKMEBpUbU=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-ezGA1LGwQVFMzV/Ogj26pooD06O7FNTXMrYWkv6AwWM=";
+  vendorHash = "sha256-AaUscVllqhDivsAc5SDbfiXDWPs/x1f7kqdr6Qhf8mg=";
 
   subPackages = [ "." ];
 
@@ -39,12 +42,15 @@ buildGoModule rec {
     git
   ];
 
-  patches = [ ./disable-auto-update.patch ];
+  patches = [
+    ./disable-auto-update.patch
+    ./set-commit.patch
+  ];
 
   preBuild = ''
-    # Embed VCS Infos
-    export GOFLAGS="$GOFLAGS -buildvcs=true"
-
+    export GOFLAGS="$GOFLAGS -buildvcs=false"
+    substituteInPlace internal/buildinfo/buildinfo.go \
+      --replace '@commit@' "$(cat COMMIT)"
     GOOS= GOARCH= CGO_ENABLED=0 go generate ./...
   '';
 
diff --git a/pkgs/by-name/fl/flyctl/set-commit.patch b/pkgs/by-name/fl/flyctl/set-commit.patch
new file mode 100644
index 000000000000..03d564f743d8
--- /dev/null
+++ b/pkgs/by-name/fl/flyctl/set-commit.patch
@@ -0,0 +1,10 @@
+--- a/internal/buildinfo/buildinfo.go
++++ b/internal/buildinfo/buildinfo.go
+@@ -117,6 +117,7 @@ func UserAgent() string {
+ }
+ 
+ func Commit() string {
++	return "@commit@"
+ 	info, _ := debug.ReadBuildInfo()
+ 	var rev = "<none>"
+ 	var dirty = ""
