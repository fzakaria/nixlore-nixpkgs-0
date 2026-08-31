From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binutils-unwrapped.plugin-api-header: enable strictDeps, enable structuredAttrs
Date: Mon, 31 Aug 2026 17:29:27 +0000
Message-ID: <558478.patch.090ab095fa3a@nixpkgs.nixlore.dev>
In-Reply-To: <558478@nixpkgs.nixlore.dev>
References: <558478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558478/commits/090ab095fa3a73e70d8595653a82261a28f97747
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/binutils/default.nix           | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 60ee7b916d5f..30afe28c4a53 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -344,14 +344,20 @@ stdenv.mkDerivation (finalAttrs: {
     # The plugin API is not a function of any targets. Expose it separately,
     # currently only used by LLVM for enabling BFD to do LTO with LLVM bitcode.
     # (Tar will exit with an error if there are no matches).
-    plugin-api-header = runCommand "libbfd-plugin-api-header" { } ''
-      mkdir -p $out
-      tar --directory=$out \
-      --extract \
-      --file=${finalAttrs.src} \
-      --strip-components=1 \
-        --wildcards '*'/include/plugin-api.h
-    '';
+    plugin-api-header =
+      runCommand "libbfd-plugin-api-header"
+        {
+          strictDeps = true;
+          __structuredAttrs = true;
+        }
+        ''
+          mkdir -p $out
+          tar --directory=$out \
+          --extract \
+          --file=${finalAttrs.src} \
+          --strip-components=1 \
+            --wildcards '*'/include/plugin-api.h
+        '';
   };
 
   __structuredAttrs = true;
