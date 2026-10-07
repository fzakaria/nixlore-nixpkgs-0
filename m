From: "Jade Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib45d: 0.3.6->0-unstable-2024-01-29
Date: Wed, 07 Oct 2026 16:04:56 +0000
Message-ID: <571386.patch.61a27c385983@nixpkgs.nixlore.dev>
In-Reply-To: <571386@nixpkgs.nixlore.dev>
References: <571386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571386/commits/61a27c3859830f21711d3b96c7f06f93aba0ff30
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6005afab92fb49d47b254f284e43cda3dec66148)
---
 pkgs/by-name/li/lib45d/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/lib45d/package.nix b/pkgs/by-name/li/lib45d/package.nix
index 33dcb2aa08e9..1f8ae382651a 100644
--- a/pkgs/by-name/li/lib45d/package.nix
+++ b/pkgs/by-name/li/lib45d/package.nix
@@ -6,23 +6,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "lib45d";
-  version = "0.3.6";
+  version = "0.3.6-unstable-2024-01-29";
   src = fetchFromGitHub {
     owner = "45Drives";
     repo = "lib45d";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-42xB30Iu2WxNrBxomVBKd/uyIRt27y/Y1ah5mckOrc0=";
+    rev = "a607e278182a3184c004c45c215aa22c15d6941d";
+    hash = "sha256-N/HC1OJe1Oa66KFdbIwIcCbV4Fi6FPSi0+KAtKJSjds=";
   };
 
-  patches = [
-    # https://github.com/45Drives/lib45d/issues/3
-    # fix "error: 'uintmax_t' has not been declared" build failure until next release
-    (fetchpatch {
-      url = "https://github.com/45Drives/lib45d/commit/a607e278182a3184c004c45c215aa22c15d6941d.patch";
-      hash = "sha256-sMAvOp4EjBXGHa9PGuuEqJvpEvUlMuzRKCfq9oqQLgY=";
-    })
-  ];
-
   installPhase = ''
     runHook preInstall
 
