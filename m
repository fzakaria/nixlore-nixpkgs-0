From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avahi: enable parallel building
Date: Sun, 19 Apr 2026 10:20:49 +0000
Message-ID: <511346.patch.8e5edd46052c@nixpkgs.nixlore.dev>
In-Reply-To: <511346@nixpkgs.nixlore.dev>
References: <511346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511346/commits/8e5edd46052ca2e64b4f795636ca25555d34003f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with 8 cores.
---
 pkgs/by-name/av/avahi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/av/avahi/package.nix b/pkgs/by-name/av/avahi/package.nix
index 09b9a602af55..56098a9ea628 100644
--- a/pkgs/by-name/av/avahi/package.nix
+++ b/pkgs/by-name/av/avahi/package.nix
@@ -222,6 +222,8 @@ stdenv.mkDerivation rec {
       ln -s avahi-compat-libdns_sd/dns_sd.h "$dev/include/dns_sd.h"
     '';
 
+  enableParallelBuilding = true;
+
   passthru.tests = {
     smoke-test = nixosTests.avahi;
     smoke-test-resolved = nixosTests.avahi-with-resolved;
