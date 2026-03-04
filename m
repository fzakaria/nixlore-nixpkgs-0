From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubebuilder: 4.10.1 -> 4.13.1
Date: Wed, 04 Mar 2026 18:08:35 +0000
Message-ID: <496625.patch.35496459bad6@nixpkgs.nixlore.dev>
In-Reply-To: <496625@nixpkgs.nixlore.dev>
References: <496625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496625/commits/35496459bad691e5b2b0874c94c1d89a002afdd3
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubebuilder/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ku/kubebuilder/package.nix b/pkgs/by-name/ku/kubebuilder/package.nix
index 5378578a23ed..a8444fd34815 100644
--- a/pkgs/by-name/ku/kubebuilder/package.nix
+++ b/pkgs/by-name/ku/kubebuilder/package.nix
@@ -13,31 +13,28 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubebuilder";
-  version = "4.10.1";
+  version = "4.13.1";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "kubebuilder";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GAHuaUVtdLvyWNeOxu46+IOw2Mf42z3yUjZNiyeE1xs=";
+    hash = "sha256-WOqrQb2haoEp57OHFo1Y1fon0lJedI/hEYKE4xrIbpM=";
   };
 
-  vendorHash = "sha256-NsD2yt73+uRitegezTWwBhF0iMCQ8XhDf6WM/j7kT0o=";
+  vendorHash = "sha256-1lbf1hXJfhdTu6Gm7dcbJlB3beITxBD83gMltZgg7Pg=";
 
   subPackages = [
-    "cmd"
+    "internal/cli/cmd"
     "."
   ];
 
   allowGoReference = true;
 
-  ldflags = [
-    "-X sigs.k8s.io/kubebuilder/v4/cmd.kubeBuilderVersion=v${finalAttrs.version}"
-    "-X sigs.k8s.io/kubebuilder/v4/cmd.goos=${go.GOOS}"
-    "-X sigs.k8s.io/kubebuilder/v4/cmd.goarch=${go.GOARCH}"
-    "-X sigs.k8s.io/kubebuilder/v4/cmd.gitCommit=unknown"
-    "-X sigs.k8s.io/kubebuilder/v4/cmd.buildDate=unknown"
-  ];
+  postPatch = ''
+    substituteInPlace internal/cli/version/version.go \
+      --replace-fail "return main.Version" 'return "v${finalAttrs.version}"'
+  '';
 
   nativeBuildInputs = [
     makeWrapper
