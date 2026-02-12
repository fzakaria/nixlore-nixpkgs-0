From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elvis-erlang: 4.1.1 -> 4.2.0
Date: Thu, 12 Feb 2026 00:52:18 +0000
Message-ID: <489596.patch.120d1a23c019@nixpkgs.nixlore.dev>
In-Reply-To: <489596@nixpkgs.nixlore.dev>
References: <489596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489596/commits/120d1a23c01937be024dddb2081dbea4612a125c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beam-modules/elvis-erlang/default.nix     |   4 +-
 .../beam-modules/elvis-erlang/rebar-deps.nix  | 139 +-----------------
 2 files changed, 5 insertions(+), 138 deletions(-)

diff --git a/pkgs/development/beam-modules/elvis-erlang/default.nix b/pkgs/development/beam-modules/elvis-erlang/default.nix
index 114df9b06b50..62e7f62f414e 100644
--- a/pkgs/development/beam-modules/elvis-erlang/default.nix
+++ b/pkgs/development/beam-modules/elvis-erlang/default.nix
@@ -11,12 +11,12 @@
 rebar3Relx rec {
   releaseType = "escript";
   pname = "elvis-erlang";
-  version = "4.1.1";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "inaka";
     repo = "elvis";
-    hash = "sha256-9aOJpKYb+M07bi6aEMt5Gtr/edOGm+jyA8bxiLyUd0g=";
+    hash = "sha256-O6T3/oe7npeLaaCRZLn4CtZ1WTjg98aPP9mrQoWCXgg=";
     tag = version;
   };
 
diff --git a/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix b/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
index ff3450f97c77..f8a3f2397496 100644
--- a/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
+++ b/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
@@ -12,76 +12,6 @@ in
 let
   self = packages // (overrides self packages);
   packages = with self; {
-    unicode_util_compat = builder {
-      name = "unicode_util_compat";
-      version = "0.7.1";
-      src = fetchHex {
-        pkg = "unicode_util_compat";
-        version = "0.7.1";
-        sha256 = "sha256-s6kXhUzjriM2GXRK0eAQLgVnMTZ3b7L6diNPPgOyNkI=";
-      };
-      beamDeps = [ ];
-    };
-    ssl_verify_fun = builder {
-      name = "ssl_verify_fun";
-      version = "1.1.7";
-      src = fetchHex {
-        pkg = "ssl_verify_fun";
-        version = "1.1.7";
-        sha256 = "sha256-/kwZDo83QB0wFnyMQF7aGUafNFd5h8dt3mE+g4u8Z/g=";
-      };
-      beamDeps = [ ];
-    };
-    parse_trans = builder {
-      name = "parse_trans";
-      version = "3.4.2";
-      src = fetchHex {
-        pkg = "parse_trans";
-        version = "3.4.2";
-        sha256 = "sha256-TCU0feO3w1cy0y5pq0PRzu4L6uPzs63htZy9PdIk2co=";
-      };
-      beamDeps = [ ];
-    };
-    mimerl = builder {
-      name = "mimerl";
-      version = "1.4.0";
-      src = fetchHex {
-        pkg = "mimerl";
-        version = "1.4.0";
-        sha256 = "sha256-E68V+faMZYhOzKOjiR1Qp7V9ghUnkvPhnYhlCqEmsUQ=";
-      };
-      beamDeps = [ ];
-    };
-    metrics = builder {
-      name = "metrics";
-      version = "1.0.1";
-      src = fetchHex {
-        pkg = "metrics";
-        version = "1.0.1";
-        sha256 = "sha256-abCa3dxPdKQHFq5U0UD5O+sPuJeNhjbq3tDDG28JnxY=";
-      };
-      beamDeps = [ ];
-    };
-    idna = builder {
-      name = "idna";
-      version = "6.1.1";
-      src = fetchHex {
-        pkg = "idna";
-        version = "6.1.1";
-        sha256 = "sha256-kjdut4lEEu0ZrEdeSob3tBPBufu1vRbczVeTQVeUTOo=";
-      };
-      beamDeps = [ unicode_util_compat ];
-    };
-    certifi = builder {
-      name = "certifi";
-      version = "2.15.0";
-      src = fetchHex {
-        pkg = "certifi";
-        version = "2.15.0";
-        sha256 = "sha256-sUftIs5x1y6v2tlPBVFlwcGC9hov9J3yi8xx0dW5SmA=";
-      };
-      beamDeps = [ ];
-    };
     zipper = builder {
       name = "zipper";
       version = "1.1.0";
@@ -92,16 +22,6 @@ let
       };
       beamDeps = [ ];
     };
-    lager = builder {
-      name = "lager";
-      version = "3.9.1";
-      src = fetchHex {
-        pkg = "lager";
-        version = "3.9.1";
-        sha256 = "sha256-P1m6daBKmeXxi/kcifRtzlNvg8bLQV/ibm51pivvN9w=";
-      };
-      beamDeps = [ goldrush ];
-    };
     katana_code = builder {
       name = "katana_code";
       version = "2.4.1";
@@ -112,44 +32,6 @@ let
       };
       beamDeps = [ ];
     };
-    jsx = builder {
-      name = "jsx";
-      version = "2.10.0";
-      src = fetchHex {
-        pkg = "jsx";
-        version = "2.10.0";
-        sha256 = "sha256-moPjcEgHKYAWlo21Bvn60PAn3jdUbrg4s64QZMOgrWI=";
-      };
-      beamDeps = [ ];
-    };
-    hackney = builder {
-      name = "hackney";
-      version = "1.17.1";
-      src = fetchHex {
-        pkg = "hackney";
-        version = "1.17.1";
-        sha256 = "sha256-0sup48gQOtAyBiPp8cM+jTeKFeqr4u6K5EGJjz01oYw=";
-      };
-      beamDeps = [
-        certifi
-        idna
-        metrics
-        mimerl
-        parse_trans
-        ssl_verify_fun
-        unicode_util_compat
-      ];
-    };
-    goldrush = builder {
-      name = "goldrush";
-      version = "0.1.9";
-      src = fetchHex {
-        pkg = "goldrush";
-        version = "0.1.9";
-        sha256 = "sha256-mctBKM/8syJ1geXU2APVQT+mQ/TrllI/d9nmk32ZTOs=";
-      };
-      beamDeps = [ ];
-    };
     getopt = builder {
       name = "getopt";
       version = "1.0.3";
@@ -162,32 +44,17 @@ let
     };
     elvis_core = builder {
       name = "elvis_core";
-      version = "4.1.1";
+      version = "4.2.0";
       src = fetchHex {
         pkg = "elvis_core";
-        version = "4.1.1";
-        sha256 = "sha256-gKViV0uNl0oudUTpqUVXFtBMngldvIyJFeJGgDHdE4U=";
+        version = "4.2.0";
+        sha256 = "sha256-q0Z8fT/zgn+LLN23XIOKsA7qXbkOHMTH5KbXVjpXRb0=";
       };
       beamDeps = [
         katana_code
         zipper
       ];
     };
-    egithub = builder {
-      name = "egithub";
-      version = "0.7.0";
-      src = fetchHex {
-        pkg = "egithub";
-        version = "0.7.0";
-        sha256 = "sha256-4AnOEe/YAI0PntWdnEiOPpq+MCoPLNbWY+TMJnVvzEw=";
-      };
-      beamDeps = [
-        goldrush
-        hackney
-        jsx
-        lager
-      ];
-    };
   };
 in
 self
