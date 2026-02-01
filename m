From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newt: move NIX_LDFLAGS into env for structuredAttrs
Date: Sun, 01 Feb 2026 23:28:43 +0000
Message-ID: <486086.patch.019c3a7de112@nixpkgs.nixlore.dev>
In-Reply-To: <486086@nixpkgs.nixlore.dev>
References: <486086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486086/commits/019c3a7de112a29aab73419931cd33b5a279b4af
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newt/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/newt/package.nix b/pkgs/by-name/ne/newt/package.nix
index 85e051a82f05..b47289f5d397 100644
--- a/pkgs/by-name/ne/newt/package.nix
+++ b/pkgs/by-name/ne/newt/package.nix
@@ -42,9 +42,15 @@ stdenv.mkDerivation rec {
     gettext # for darwin with clang
   ];
 
-  NIX_LDFLAGS =
-    "-lncurses"
-    + lib.optionalString stdenv.hostPlatform.isDarwin " -L${python3}/lib -lpython${python3.pythonVersion}";
+  env.NIX_LDFLAGS = toString (
+    [
+      "-lncurses"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-L${python3}/lib"
+      "-lpython${python3.pythonVersion}"
+    ]
+  );
 
   preConfigure = ''
     # If CPP is set explicitly, configure and make will not agree about which
