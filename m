From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sshm: migrate to finalAttrs
Date: Wed, 08 Oct 2025 16:46:43 +0000
Message-ID: <449990.patch.799404675215@nixpkgs.nixlore.dev>
In-Reply-To: <449990@nixpkgs.nixlore.dev>
References: <449990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449990/commits/799404675215d5be2df5b29a42a17a8628c21efb
X-GitHub-Login: cedev-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshm/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ss/sshm/package.nix b/pkgs/by-name/ss/sshm/package.nix
index c0a4ee336dae..a2c9da5b053d 100644
--- a/pkgs/by-name/ss/sshm/package.nix
+++ b/pkgs/by-name/ss/sshm/package.nix
@@ -4,33 +4,34 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "sshm";
   version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "Gu1llaum-3";
     repo = "sshm";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-tDaRRZXj0XJ8XpCxs2b6Bm3qvfcE8t9CfR3mxuOrPDM=";
   };
 
   vendorHash = "sha256-aU/+bxcETs/Jq5FVAdiioyuc1AufvWeiqFQ7uo1cK1k=";
 
   subPackages = [ "." ];
+
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/Gu1llaum-3/sshm/cmd.AppVersion=${version}"
+    "-X=github.com/Gu1llaum-3/sshm/cmd.AppVersion=${finalAttrs.version}"
   ];
 
   meta = {
     description = "Terminal UI to manage and connect to SSH hosts";
-    mainProgram = "sshm";
     homepage = "https://github.com/Gu1llaum-3/sshm";
-    changelog = "https://github.com/Gu1llaum-3/sshm/releases/tag/${version}";
+    changelog = "https://github.com/Gu1llaum-3/sshm/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ cedev-1 ];
+    mainProgram = "sshm";
   };
-}
+})
