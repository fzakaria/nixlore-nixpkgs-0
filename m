From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] icu: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:39 +0000
Message-ID: <447520.patch.fe1739a549db@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/fe1739a549dbd01a6590bf22a6bf7a4039a6a29c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/icu/make-icu.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
index 00ba528081ac..a6b809685711 100644
--- a/pkgs/development/libraries/icu/make-icu.nix
+++ b/pkgs/development/libraries/icu/make-icu.nix
@@ -144,7 +144,13 @@ let
           substituteInPlace "$dev/bin/icu-config" \
             ${lib.concatMapStringsSep " " (r: "--replace '${r.from}' '${r.to}'") replacements}
         ''
-      );
+      )
+      # TODO: use MINGW_MOVEDLLSTOBINDIR?
+      + lib.optionalString stdenv.hostPlatform.isCygwin ''
+        mkdir -p "$out"/bin
+        set -x
+        mv "$out"/lib/cyg*.dll "$out"/bin/
+      '';
 
     postFixup = ''moveToOutput lib/icu "$dev" '';
   };
