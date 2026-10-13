From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.git: 2.36pre20261013_07fd28bd -> 2.36pre20261013_a9f38ea0
Date: Tue, 13 Oct 2026 17:34:56 +0000
Message-ID: <573698.patch.2ec8a51c7d3a@nixpkgs.nixlore.dev>
In-Reply-To: <573698@nixpkgs.nixlore.dev>
References: <573698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573698/commits/2ec8a51c7d3a0ef8334ea423d2faba2ffdacb65b
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When doing the security release I had to manually push to master, because
private GH forks are still broken. Temporarily disabling the rulesets sadly
accidentally allowed some unintentional PRs to be merged which were failing
CI. I manually reverted one but forgot another one. This updates to the fixed
Nix version that includes the revert.
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index e1e2aca4bc44..1c0e916253c5 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -208,8 +208,8 @@ lib.makeExtensible (
           src = fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
-            rev = "07fd28bdb5c9474768a52f1072bd3f70525c789c";
-            hash = "sha256-2FZ5ACZiycNosv537iLBdDWLYvMZrI90oOBa1/z+9N4=";
+            rev = "a9f38ea0ee89f550616f342386f45e896f4abd18";
+            hash = "sha256-jUzXXzi1x8Ub4kdBCMcrz1LoCuElBq4mFjOw59rFPCE=";
           };
         in
         (nixDependencies.callPackage ./modular/packages.nix {
