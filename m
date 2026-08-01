From: "Anton Tayanovskyy" <anton.tayanovskyy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: add OBJC_DISABLE_INITIALIZE_FORK_SAFETY for darwin sage-env
Date: Sat, 01 Aug 2026 03:42:08 +0000
Message-ID: <547958.patch.d9188fb0b456@nixpkgs.nixlore.dev>
In-Reply-To: <547958@nixpkgs.nixlore.dev>
References: <547958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547958/commits/d9188fb0b45622823603817398eb1551de0bc198
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy Darwin-specific env var following the upstream `./src/bin/sage-env` code. This change helps
`ext_rep.py` doctests pass on Darwin. For historical reasons the Nix packaging rewrites upstream
`sage-env` completely so it does not automatically inherit these workarounds.
---
 pkgs/by-name/sa/sage/sage-env.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sa/sage/sage-env.nix b/pkgs/by-name/sa/sage/sage-env.nix
index bd96c0465077..33b135d65035 100644
--- a/pkgs/by-name/sa/sage/sage-env.nix
+++ b/pkgs/by-name/sa/sage/sage-env.nix
@@ -186,5 +186,11 @@ writeTextFile rec {
         gap
       ]
     }''${DYLD_LIBRARY_PATH:+:}$DYLD_LIBRARY_PATH"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Adapted from src/bin/sage-env in the upstream repo (sagemath/sage).
+    #
+    # See also: sagemath/sage#25921
+    export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES
   '';
 }
