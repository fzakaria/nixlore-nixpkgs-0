From: "tinger" <tinger@tinger.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brscan5: pass SANE backend names through
Date: Fri, 27 Nov 2026 15:05:09 +0000
Message-ID: <594217.patch.092ff4841025@nixpkgs.nixlore.dev>
In-Reply-To: <594217@nixpkgs.nixlore.dev>
References: <594217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594217/commits/092ff4841025b1821033655d233a3a9a7d12b0ef
X-GitHub-Login: tingerrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the evaluation of `nixosTests.brscan5`.
---
 pkgs/by-name/br/brscan5/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brscan5/package.nix b/pkgs/by-name/br/brscan5/package.nix
index 67fc343b3148..71bcbc74268d 100644
--- a/pkgs/by-name/br/brscan5/package.nix
+++ b/pkgs/by-name/br/brscan5/package.nix
@@ -131,7 +131,10 @@ stdenv.mkDerivation rec {
 
   dontPatchELF = true;
 
-  passthru.tests = { inherit (nixosTests) brscan5; };
+  passthru = {
+    saneBackendNames = [ "brother5" ];
+    tests = { inherit (nixosTests) brscan5; };
+  };
 
   meta = {
     description = "Brother brscan5 sane backend driver";
