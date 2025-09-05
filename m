From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] amazon-ssm-agent: use `makeBinaryWrapper`
Date: Fri, 05 Sep 2025 05:50:09 +0000
Message-ID: <440327.patch.9febf43ee0b8@nixpkgs.nixlore.dev>
In-Reply-To: <440327@nixpkgs.nixlore.dev>
References: <440327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440327/commits/9febf43ee0b82f2ec19ef669146435fb5989630e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-ssm-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ssm-agent/package.nix b/pkgs/by-name/am/amazon-ssm-agent/package.nix
index 146b76d69842..cd4cfdadf91a 100644
--- a/pkgs/by-name/am/amazon-ssm-agent/package.nix
+++ b/pkgs/by-name/am/amazon-ssm-agent/package.nix
@@ -2,7 +2,7 @@
   lib,
   writeShellScriptBin,
   buildGoModule,
-  makeWrapper,
+  makeBinaryWrapper,
   darwin,
   fetchFromGitHub,
   coreutils,
@@ -63,7 +63,7 @@ buildGoModule (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    makeWrapper
+    makeBinaryWrapper
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.DarwinTools
