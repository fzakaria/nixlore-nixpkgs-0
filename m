From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEmscriptenPackage: move EMCONFIGURE_JS into env for structuredAttrs
Date: Mon, 23 Mar 2026 11:17:55 +0000
Message-ID: <502526.patch.1f2a70b198f7@nixpkgs.nixlore.dev>
In-Reply-To: <502526@nixpkgs.nixlore.dev>
References: <502526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502526/commits/1f2a70b198f77a46487f8121b5ac09f2c0102e0e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/em-modules/generic/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/em-modules/generic/default.nix b/pkgs/development/em-modules/generic/default.nix
index 394defdb631d..262e0bd1abf0 100644
--- a/pkgs/development/em-modules/generic/default.nix
+++ b/pkgs/development/em-modules/generic/default.nix
@@ -37,8 +37,10 @@ wrapDerivation (
     ]
     ++ nativeBuildInputs;
 
-    # fake conftest results with emscripten's python magic
-    EMCONFIGURE_JS = 2;
+    env = args.env or { } // {
+      # fake conftest results with emscripten's python magic
+      EMCONFIGURE_JS = 2;
+    };
 
     # removes archive indices
     dontStrip = args.dontStrip or true;
