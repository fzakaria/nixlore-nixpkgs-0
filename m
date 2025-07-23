From: "Anthony Rabbito" <arabbito@coreweave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubebuilder: 4.5.1 -> 4.7.0
Date: Wed, 23 Jul 2025 02:50:28 +0000
Message-ID: <427630.patch.de67f8b54eea@nixpkgs.nixlore.dev>
In-Reply-To: <427630@nixpkgs.nixlore.dev>
References: <427630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427630/commits/de67f8b54eeaa99fd6332170faaa310bdb29fdb3
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony Rabbito <arabbito@coreweave.com>
---
 pkgs/by-name/ku/kubebuilder/package.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ku/kubebuilder/package.nix b/pkgs/by-name/ku/kubebuilder/package.nix
index ac165c9c7a5d..7b6f16099c62 100644
--- a/pkgs/by-name/ku/kubebuilder/package.nix
+++ b/pkgs/by-name/ku/kubebuilder/package.nix
@@ -13,27 +13,30 @@
 
 buildGoModule rec {
   pname = "kubebuilder";
-  version = "4.5.1";
+  version = "4.7.0";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "kubebuilder";
     rev = "v${version}";
-    hash = "sha256-KXT7rW4HH9sSidqofp86tHClfpRQPnMo1K1LzfDyL3I=";
+    hash = "sha256-ZkBWpYtTfv4bzyqgqHNBLjpK06qzyrgHU3ty+z1efs4=";
   };
 
-  vendorHash = "sha256-rcL79JLZfuvFraqrRWQKrGuUfnRh1IxGidZ/vMeBrZM=";
+  vendorHash = "sha256-YtvIx0+kKEjC3hsHvXbZZhNqJD2gmjaS3tWtEWaU7SQ=";
 
-  subPackages = [ "cmd" ];
+  subPackages = [
+    "cmd"
+    "."
+  ];
 
   allowGoReference = true;
 
   ldflags = [
-    "-X main.kubeBuilderVersion=v${version}"
-    "-X main.goos=${go.GOOS}"
-    "-X main.goarch=${go.GOARCH}"
-    "-X main.gitCommit=unknown"
-    "-X main.buildDate=unknown"
+    "-X sigs.k8s.io/kubebuilder/v4/cmd.kubeBuilderVersion=v${version}"
+    "-X sigs.k8s.io/kubebuilder/v4/cmd.goos=${go.GOOS}"
+    "-X sigs.k8s.io/kubebuilder/v4/cmd.goarch=${go.GOARCH}"
+    "-X sigs.k8s.io/kubebuilder/v4/cmd.gitCommit=unknown"
+    "-X sigs.k8s.io/kubebuilder/v4/cmd.buildDate=unknown"
   ];
 
   nativeBuildInputs = [
@@ -43,12 +46,12 @@ buildGoModule rec {
   ];
 
   postInstall = ''
-    mv $out/bin/cmd $out/bin/kubebuilder
     wrapProgram $out/bin/kubebuilder \
       --prefix PATH : ${
         lib.makeBinPath [
           go
           gnumake
+          git
         ]
       }
 
