From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dns-collector: clean-up
Date: Fri, 08 May 2026 11:47:52 +0000
Message-ID: <518037.patch.33c4942a1d29@nixpkgs.nixlore.dev>
In-Reply-To: <518037@nixpkgs.nixlore.dev>
References: <518037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518037/commits/33c4942a1d298862e7d90e54afa855aad5e58ee6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dns-collector/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dn/dns-collector/package.nix b/pkgs/by-name/dn/dns-collector/package.nix
index e3ba0aef05da..2a5f099884c9 100644
--- a/pkgs/by-name/dn/dns-collector/package.nix
+++ b/pkgs/by-name/dn/dns-collector/package.nix
@@ -5,6 +5,7 @@
   nix-update-script,
   versionCheckHook,
 }:
+
 buildGoModule (finalAttrs: {
   pname = "dns-collector";
   version = "2.2.3";
@@ -15,16 +16,16 @@ buildGoModule (finalAttrs: {
     tag = "v${finalAttrs.version}";
     hash = "sha256-hqSfL3R0fp7uYBGoD1Wu0ZNLq1VnOvcN0n8zzfRXTfA=";
   };
+
   subPackages = [ "." ];
 
   ldflags = [
     "-s"
-    "-w"
-    "-X github.com/prometheus/common/version.BuildDate=1970-01-01T00:00:00Z"
-    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
-    "-X github.com/prometheus/common/version.Branch=master"
-    "-X github.com/prometheus/common/version.Revision=${finalAttrs.src.rev}"
-    "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"
+    "-X=github.com/prometheus/common/version.BuildDate=1970-01-01T00:00:00Z"
+    "-X=github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
+    "-X=github.com/prometheus/common/version.Branch=master"
+    "-X=github.com/prometheus/common/version.Revision=${finalAttrs.src.rev}"
+    "-X=github.com/prometheus/common/version.Version=${finalAttrs.version}"
   ];
 
   vendorHash = "sha256-i1Ogo5zRYaEgiYMMTUjI2WiL2gABw2r31/WslXLzowI=";
@@ -39,7 +40,7 @@ buildGoModule (finalAttrs: {
   meta = {
     changelog = "https://github.com/dmachart/dns-collector/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/dmachart/dns-collector";
-    description = "Ingesting, pipelining, and enhancing your DNS logs with usage indicators, security analysis, and additional metadata. ";
+    description = "Ingesting, pipelining, and enhancing your DNS logs with usage indicators, security analysis, and additional metadata";
     license = lib.licenses.mit;
     mainProgram = "go-dnscollector";
     maintainers = with lib.maintainers; [ paepcke ];
