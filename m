From: "Leon Schumacher" <leonsch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-tuwunel: also remove gcc & explain what's being done
Date: Sun, 16 Nov 2025 21:59:37 +0000
Message-ID: <462394.patch.6454b7c5f078@nixpkgs.nixlore.dev>
In-Reply-To: <462394@nixpkgs.nixlore.dev>
References: <462394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462394/commits/6454b7c5f078c5b36b042f94406cc52891798d3e
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-tuwunel/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
index 95add6aec864..547c76cdfdc0 100644
--- a/pkgs/by-name/ma/matrix-tuwunel/package.nix
+++ b/pkgs/by-name/ma/matrix-tuwunel/package.nix
@@ -161,9 +161,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   doCheck = true;
 
+  # tuwunel writes crate compilation commands into the executable,
+  # leading to Nix picking up rustc & gcc as runtime dependencies
+  # https://github.com/matrix-construct/tuwunel/blob/728085bd1b5f7bfd7d3f87108eaa4b4d4d51f3e6/src/core/info/rustc.rs#L20
+  # https://github.com/matrix-construct/tuwunel/blob/728085bd1b5f7bfd7d3f87108eaa4b4d4d51f3e6/src/macros/mod.rs#L42
+  # this bloats the closure by ~1.8GB -> we want to remove these paths (doesn't break any functionality)
   postInstall = ''
-    # fix rustc leaking into the runtime closure (it writes crate compilation commands into the executable)
-    remove-references-to -t ${rustc-unwrapped} $out/bin/tuwunel
+    remove-references-to    \
+      -t ${rustc-unwrapped} \
+      -t ${stdenv.cc}       \
+      $out/bin/tuwunel
   '';
 
   passthru = {
