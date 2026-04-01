From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig.fetchDeps: add opt-in option for fetching all deps
Date: Wed, 01 Apr 2026 03:52:25 +0000
Message-ID: <505542.patch.f8939f0d0ce6@nixpkgs.nixlore.dev>
In-Reply-To: <505542@nixpkgs.nixlore.dev>
References: <505542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505542/commits/f8939f0d0ce6d8e1a5171f01512493899e813dac
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/fetcher.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/zig/fetcher.nix b/pkgs/development/compilers/zig/fetcher.nix
index abb8acaa0838..f64f3de8f841 100644
--- a/pkgs/development/compilers/zig/fetcher.nix
+++ b/pkgs/development/compilers/zig/fetcher.nix
@@ -8,11 +8,12 @@
   version,
   name ? "${pname}-${version}",
   src,
+  fetchAll ? false,
   hash ? lib.fakeHash,
-}@args:
+}:
 runCommand "${name}-zig-deps"
   {
-    inherit (args) src;
+    inherit src fetchAll;
 
     nativeBuildInputs = [ zig ];
 
@@ -26,7 +27,7 @@ runCommand "${name}-zig-deps"
     runHook unpackPhase
 
     cd $sourceRoot
-    zig build --fetch
+    zig build --fetch''${fetchAll:+=all}
 
     mv $ZIG_GLOBAL_CACHE_DIR/p $out
   ''
