From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bintools: create unprefixed symlinks for musl systems using pkgsStatic
Date: Sat, 13 Jun 2026 16:27:06 +0000
Message-ID: <531406.patch.093428af339c@nixpkgs.nixlore.dev>
In-Reply-To: <531406@nixpkgs.nixlore.dev>
References: <531406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531406/commits/093428af339cd0a9531012bf76952470c10811f9
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 1a9ce996c0dd..e43a65e451bc 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -271,6 +271,14 @@ stdenvNoCC.mkDerivation {
       basename=$(basename "${if exeSuffix != "" then "\${variant%${exeSuffix}}" else "$variant"}")
       wrap $basename ${./ld-wrapper.sh} $variant
     done
+  ''
+
+  # targetPlatform and hostPlatform have the same config (e.g. differ only in isStatic),
+  # so also create unprefixed symlinks for native toolchain compatibility
+  + optionalString (targetPlatform.config == hostPlatform.config && targetPlatform != hostPlatform) ''
+    for f in $out/bin/${targetPrefix}*; do
+      ln -s "$f" "$out/bin/''${f##*${targetPrefix}}" 2>/dev/null || true
+    done
   '';
 
   strictDeps = true;
