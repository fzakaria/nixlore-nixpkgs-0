From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildDubPackage: explicitly set fetchSubmodules
Date: Sun, 02 Aug 2026 19:54:10 +0000
Message-ID: <548537.patch.746b46a67853@nixpkgs.nixlore.dev>
In-Reply-To: <548537@nixpkgs.nixlore.dev>
References: <548537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548537/commits/746b46a678539980e16682f95ae7d24dfaba0b4b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e445b406e2e0ff47f6968708916eb98f7aea60a6)
---
 pkgs/build-support/dlang/builddubpackage/import-dub-lock.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/dlang/builddubpackage/import-dub-lock.nix b/pkgs/build-support/dlang/builddubpackage/import-dub-lock.nix
index 121d21df9d99..3c7c2279a0e3 100644
--- a/pkgs/build-support/dlang/builddubpackage/import-dub-lock.nix
+++ b/pkgs/build-support/dlang/builddubpackage/import-dub-lock.nix
@@ -41,6 +41,7 @@ let
       src = fetchgit {
         url = repository;
         rev = version;
+        fetchSubmodules = true; # this is the default, but let's be explicit
         inherit sha256;
       };
     };
