From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shine: 3.1.1 -> 3.1.1-unstable-2023-01-01
Date: Tue, 16 Dec 2025 14:23:30 +0000
Message-ID: <471362.patch.d45774a34c44@nixpkgs.nixlore.dev>
In-Reply-To: <471362@nixpkgs.nixlore.dev>
References: <471362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471362/commits/d45774a34c44dd9385f6e370e8cc49a62c524f0e
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/toots/shine/compare/3.1.1..ab5e3526b64af1a2eaa43aa6f441a7312e013519

Changelog: https://github.com/toots/shine/blob/ab5e3526b64af1a2eaa43aa6f441a7312e013519/ChangeLog

New version contains commit fixing build with gcc15:
https://github.com/toots/shine/commit/098b9aaa6770a41bdf3f9c049307c1398f04d2d3

Fixes build failure with gcc15:
```
src/lib/l3mdct.c:33:6: error: conflicting types for 'shine_mdct_initialise';
have 'void(shine_global_config *)' {aka 'void(struct shine_global_flags *)'}
   33 | void shine_mdct_initialise(shine_global_config *config)
      |      ^~~~~~~~~~~~~~~~~~~~~
In file included from src/lib/l3mdct.c:4:
src/lib/l3mdct.h:4:6: note: previous declaration of 'shine_mdct_initialise'
with type 'void(void)'
    4 | void shine_mdct_initialise();
      |      ^~~~~~~~~~~~~~~~~~~~~
```
---
 pkgs/by-name/sh/shine/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shine/package.nix b/pkgs/by-name/sh/shine/package.nix
index 903fd51e4edf..ad53d5aed78a 100644
--- a/pkgs/by-name/sh/shine/package.nix
+++ b/pkgs/by-name/sh/shine/package.nix
@@ -5,15 +5,15 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "shine";
-  version = "3.1.1";
+  version = "3.1.1-unstable-2023-01-01";
 
   src = fetchFromGitHub {
     owner = "toots";
     repo = "shine";
-    rev = version;
-    sha256 = "06nwylqqji0i1isdprm2m5qsdj4qiywcgnp69c5b55pnw43f07qg";
+    rev = "ab5e3526b64af1a2eaa43aa6f441a7312e013519";
+    hash = "sha256-rlKWVgIl/WVIzwwMuPyWaiwvbpZi5HvKXU3S6qLoN3I=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
