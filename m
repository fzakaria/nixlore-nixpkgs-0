From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] prometheus-pushgateway: Use finalAttrs
Date: Thu, 13 Nov 2025 16:27:45 +0000
Message-ID: <461299.patch.54aa6ce9c8cc@nixpkgs.nixlore.dev>
In-Reply-To: <461299@nixpkgs.nixlore.dev>
References: <461299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461299/commits/54aa6ce9c8ccf9bd31250443b782ca94189fd033
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-pushgateway/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-pushgateway/package.nix b/pkgs/by-name/pr/prometheus-pushgateway/package.nix
index 4a99a7435d2a..c3a3c8e50fd5 100644
--- a/pkgs/by-name/pr/prometheus-pushgateway/package.nix
+++ b/pkgs/by-name/pr/prometheus-pushgateway/package.nix
@@ -6,14 +6,14 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "pushgateway";
   version = "1.11.2";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "pushgateway";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-Mc4yEd9CRfLZ4ZpcMnwQpoIXQpUerdxYD90FWRBzS20=";
   };
 
@@ -22,9 +22,9 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/prometheus/common/version.Version=${version}"
-    "-X github.com/prometheus/common/version.Revision=${version}"
-    "-X github.com/prometheus/common/version.Branch=${version}"
+    "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"
+    "-X github.com/prometheus/common/version.Revision=${finalAttrs.version}"
+    "-X github.com/prometheus/common/version.Branch=${finalAttrs.version}"
     "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
     "-X github.com/prometheus/common/version.BuildDate=19700101-00:00:00"
   ];
@@ -45,4 +45,4 @@ buildGoModule rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ benley ];
   };
-}
+})
