From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eden: 0.2.0 -> 0.2.1
Date: Wed, 03 Jun 2026 18:58:16 +0000
Message-ID: <527691.patch.d6d8ad57e553@nixpkgs.nixlore.dev>
In-Reply-To: <527691@nixpkgs.nixlore.dev>
References: <527691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527691/commits/d6d8ad57e5538e6a506075d1ea9d01b8dc921abb
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/ed/eden/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index 67bc9cae1607..179f7ec5d6f8 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -57,27 +57,16 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eden";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitea {
     domain = "git.eden-emu.dev";
     owner = "eden-emu";
     repo = "eden";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q/tJP6AHAtW9AXn9G+8dF4oTlKDfNHN4cuTKXtYq0T8=";
+    hash = "sha256-79/JmIRWysoc3psJqMFyiNc2gjTY4VhJfdNaiTvisMk=";
   };
 
-  patches = [
-    (fetchpatch {
-      # httplib uses `SameMinorVersion` compatibility for its CMake files which
-      # makes it reject the nixpkgs version which is newer
-      name = "revert-httplib-version-specification.patch";
-      url = "https://git.eden-emu.dev/eden-emu/eden/commit/9c13c71da8dcc37d03fc53bc3bc16978a65fd8f2.patch";
-      hash = "sha256-g7q40BDb9TKE8eudBS7Smajq5EYCzxSemZgsl2ialJo=";
-      revert = true;
-    })
-  ];
-
   strictDeps = true;
   __structuredAttrs = true;
 
