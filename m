From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dnsdist: inherit both NixOS tests
Date: Sun, 28 Jun 2026 01:44:57 +0000
Message-ID: <536172.patch.1faac95b497c@nixpkgs.nixlore.dev>
In-Reply-To: <536172@nixpkgs.nixlore.dev>
References: <536172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536172/commits/1faac95b497cadb14c8e5ffcc0ef221c8afa9559
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise `nix-build -A dnsdist.tests` doesn't build anything.

(cherry picked from commit 261068a53f307e5eb66e9524bffeb7ae5321c34a)
---
 pkgs/by-name/dn/dnsdist/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnsdist/package.nix b/pkgs/by-name/dn/dnsdist/package.nix
index b55b67b3bdb6..4da51ddf2a40 100644
--- a/pkgs/by-name/dn/dnsdist/package.nix
+++ b/pkgs/by-name/dn/dnsdist/package.nix
@@ -89,9 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  passthru.tests = {
-    inherit (nixosTests) dnsdist;
-  };
+  passthru.tests = nixosTests.dnsdist;
 
   meta = {
     changelog = "https://www.dnsdist.org/changelog.html";
