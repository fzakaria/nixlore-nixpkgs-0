From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] knot-dns: add knot-resolver-manager_6 to .passthru.tests
Date: Sat, 17 Jan 2026 14:29:32 +0000
Message-ID: <481042.patch.c3eacc4bb7ca@nixpkgs.nixlore.dev>
In-Reply-To: <481042@nixpkgs.nixlore.dev>
References: <481042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481042/commits/c3eacc4bb7ca9ed5d5ae85a9ec4b22f779ee9f69
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07db9279c06c4fca9f3b4468638a048b0bb1bb57)
---
 pkgs/by-name/kn/knot-dns/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/kn/knot-dns/package.nix b/pkgs/by-name/kn/knot-dns/package.nix
index c149b3d7faf3..b047cd0d7d7e 100644
--- a/pkgs/by-name/kn/knot-dns/package.nix
+++ b/pkgs/by-name/kn/knot-dns/package.nix
@@ -27,6 +27,7 @@
   autoreconfHook,
   nixosTests,
   knot-resolver_5,
+  knot-resolver-manager_6,
   knot-dns,
   runCommandLocal,
 }:
@@ -116,6 +117,7 @@ stdenv.mkDerivation rec {
     inherit knot-resolver_5;
   }
   // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    inherit knot-resolver-manager_6; # not very reliable on non-Linux yet
     inherit (nixosTests) knot kea;
     prometheus-exporter = nixosTests.prometheus-exporters.knot;
     # Some dependencies are very version-sensitive, so the might get dropped
