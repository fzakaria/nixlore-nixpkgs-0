From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fetchurl: make netrcImpureEnvVars overridable via <pkg>.overrideAttrs
Date: Mon, 24 Nov 2025 06:02:34 +0000
Message-ID: <464474.patch.8189a6f571ab@nixpkgs.nixlore.dev>
In-Reply-To: <464474@nixpkgs.nixlore.dev>
References: <464474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464474/commits/8189a6f571ab28b57fcfc533a57634420b64ee9a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 03021b630181..fe3ec3247713 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -324,13 +324,14 @@ lib.extendMkDerivation {
         downloadToTemp
         executable
         mirrorsFile
+        netrcImpureEnvVars
         netrcPhase
         postFetch
         recursiveHash
         showURLs
         ;
 
-      impureEnvVars = impureEnvVars ++ netrcImpureEnvVars;
+      impureEnvVars = impureEnvVars ++ finalAttrs.netrcImpureEnvVars;
 
       nixpkgsVersion = lib.trivial.release;
 
