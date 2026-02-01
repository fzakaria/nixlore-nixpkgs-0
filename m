From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] mceinject: move NIX_LDFLAGS into env for structuredAttrs
Date: Sun, 01 Feb 2026 21:59:18 +0000
Message-ID: <486055.patch.833ab7015366@nixpkgs.nixlore.dev>
In-Reply-To: <486055@nixpkgs.nixlore.dev>
References: <486055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486055/commits/833ab7015366483a5bac368b4f2930a94a5a6efa
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mceinject/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mceinject/package.nix b/pkgs/by-name/mc/mceinject/package.nix
index 009f91995bea..b8ce458b8a88 100644
--- a/pkgs/by-name/mc/mceinject/package.nix
+++ b/pkgs/by-name/mc/mceinject/package.nix
@@ -22,9 +22,14 @@ stdenv.mkDerivation {
     bison
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-Os -g -Wall";
-
-  NIX_LDFLAGS = [ "-lpthread" ];
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Os"
+      "-g"
+      "-Wall"
+    ];
+    NIX_LDFLAGS = toString [ "-lpthread" ];
+  };
 
   makeFlags = [ "prefix=" ];
 
