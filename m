From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomacro: unbreak build
Date: Tue, 16 Jun 2026 07:49:16 +0000
Message-ID: <532222.patch.01d12cd814f7@nixpkgs.nixlore.dev>
In-Reply-To: <532222@nixpkgs.nixlore.dev>
References: <532222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532222/commits/01d12cd814f7d4031fe11dd599d50f21a01b2350
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomacro/package.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gomacro/package.nix b/pkgs/by-name/go/gomacro/package.nix
index 9d494f5abcd5..214d63e93f6a 100644
--- a/pkgs/by-name/go/gomacro/package.nix
+++ b/pkgs/by-name/go/gomacro/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "gomacro";
   version = "2.7-unstable-2024-01-07";
 
@@ -15,7 +15,26 @@ buildGoModule {
     hash = "sha256-16u3eByFmnY12M2CEhSJKLIT0KP9nbvTv+BnqWwNTcg=";
   };
 
-  vendorHash = "sha256-ok71QlBHGasGVt+CGwGqhgmx5JLkQcdlU/KX+W1A5Ws=";
+  vendorHash = "sha256-/2wnzc56knUH/GE5h7oMLhnM+8vPCFICu1wfgUcJJEE=";
+
+  overrideModAttrs = oldAttrs: {
+    postPatch = (oldAttrs.postPatch or "") + ''
+      export GOCACHE=$TMPDIR/go-cache
+      export GOPATH=$TMPDIR/go
+      go mod edit -replace golang.org/x/tools=golang.org/x/tools@v0.30.0
+      go mod tidy
+    '';
+    postBuild = (oldAttrs.postBuild or "") + ''
+      cp go.mod go.sum vendor/
+    '';
+  };
+
+  preBuild = ''
+    if [ -d vendor ]; then
+      chmod -R u+w vendor
+      cp vendor/go.mod vendor/go.sum .
+    fi
+  '';
 
   subPackages = [ "." ];
 
@@ -25,6 +44,5 @@ buildGoModule {
     homepage = "https://github.com/cosmos72/gomacro";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ shofius ];
-    broken = true;
   };
-}
+})
