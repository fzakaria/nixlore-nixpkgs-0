From: "SaltedFishes" <main@saltedfishes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptsetup: make systemd token modules discoverable
Date: Wed, 31 Dec 2025 20:32:44 +0000
Message-ID: <475715.patch.682cbdc91b9c@nixpkgs.nixlore.dev>
In-Reply-To: <475715@nixpkgs.nixlore.dev>
References: <475715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475715/commits/682cbdc91b9c1a7a6cf1c20134ce11803c52fb74
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptsetup/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
index 5ab95727c063..b8a927760cd9 100644
--- a/pkgs/by-name/cr/cryptsetup/package.nix
+++ b/pkgs/by-name/cr/cryptsetup/package.nix
@@ -11,6 +11,7 @@
   popt,
   nixosTests,
   libargon2,
+  systemd,
   withInternalArgon2 ? false,
 
   # Programs enabled by default upstream are implicitly enabled unless
@@ -69,6 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!withInternalArgon2) [
     "--enable-libargon2"
   ]
+  ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
+    "--with-luks2-external-tokens-path=${systemd}/lib/cryptsetup"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isStatic [
     "--disable-external-tokens"
     # We have to override this even though we're removing token
@@ -90,6 +94,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  postFixup = lib.optionals (!stdenv.hostPlatform.isStatic) ''
+    patchelf --add-rpath "${systemd}/lib/cryptsetup" $out/lib/libcryptsetup.so
+  '';
+
   # The test [7] header backup in compat-test fails with a mysterious
   # "out of memory" error, even though tons of memory is available.
   # Issue filed upstream: https://gitlab.com/cryptsetup/cryptsetup/-/issues/763
