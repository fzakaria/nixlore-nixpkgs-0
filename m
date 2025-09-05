From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] amazon-ssm-agent: use `finalAttrs`
Date: Fri, 05 Sep 2025 05:50:08 +0000
Message-ID: <440327.patch.cfbcdb7021ed@nixpkgs.nixlore.dev>
In-Reply-To: <440327@nixpkgs.nixlore.dev>
References: <440327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440327/commits/cfbcdb7021edff492d2821eaddcce3ea7747d30a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-ssm-agent/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ssm-agent/package.nix b/pkgs/by-name/am/amazon-ssm-agent/package.nix
index 2bcdd3b50dc1..146b76d69842 100644
--- a/pkgs/by-name/am/amazon-ssm-agent/package.nix
+++ b/pkgs/by-name/am/amazon-ssm-agent/package.nix
@@ -40,14 +40,14 @@ let
     "sessionworker" = "ssm-session-worker";
   };
 in
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "amazon-ssm-agent";
   version = "3.3.2299.0";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "amazon-ssm-agent";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-8jqsAGnfn6+a+Zs9XfIyHzG/+jPO+UoSVsm0GHthq3E=";
   };
 
@@ -99,7 +99,7 @@ buildGoModule rec {
     substituteInPlace agent/rebooter/rebooter_unix.go \
       --replace-fail "/sbin/shutdown" "shutdown"
 
-    echo "${version}" > VERSION
+    echo "${finalAttrs.version}" > VERSION
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace agent/managedInstances/fingerprint/hardwareInfo_unix.go \
@@ -169,7 +169,7 @@ buildGoModule rec {
 
   meta = {
     description = "Agent to enable remote management of your Amazon EC2 instance configuration";
-    changelog = "https://github.com/aws/amazon-ssm-agent/releases/tag/${version}";
+    changelog = "https://github.com/aws/amazon-ssm-agent/releases/tag/${finalAttrs.version}";
     homepage = "https://github.com/aws/amazon-ssm-agent";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
@@ -179,4 +179,4 @@ buildGoModule rec {
       arianvp
     ];
   };
-}
+})
