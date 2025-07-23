From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgsStatic.nix-eval-jobs: reduce closure size
Date: Wed, 23 Jul 2025 07:39:36 +0000
Message-ID: <427671.patch.f04100421fb6@nixpkgs.nixlore.dev>
In-Reply-To: <427671@nixpkgs.nixlore.dev>
References: <427671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427671/commits/f04100421fb6fae232554390a6086c3bd42d28bf
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The runtime closure is reduced from 430 MB to 40 MB this way.
---
 pkgs/tools/package-management/nix-eval-jobs/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/nix-eval-jobs/default.nix b/pkgs/tools/package-management/nix-eval-jobs/default.nix
index 2b99958ad7c8..7a9e4772917a 100644
--- a/pkgs/tools/package-management/nix-eval-jobs/default.nix
+++ b/pkgs/tools/package-management/nix-eval-jobs/default.nix
@@ -35,6 +35,11 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   # Since this package is intimately tied to a specific Nix release, we
   # propagate the Nix used for building it to make it easier for users
   # downstream to reference it.
