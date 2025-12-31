From: "SaltedFishes" <181848079+SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptsetup: make systemd token modules discoverable
Date: Wed, 31 Dec 2025 20:13:40 +0000
Message-ID: <475710.patch.fa4df395e3b2@nixpkgs.nixlore.dev>
In-Reply-To: <475710@nixpkgs.nixlore.dev>
References: <475710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475710/commits/fa4df395e3b26fd8b125343b0ca8f478bebd3204
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptsetup/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
index 5ab95727c063..47efa9ab3d56 100644
--- a/pkgs/by-name/cr/cryptsetup/package.nix
+++ b/pkgs/by-name/cr/cryptsetup/package.nix
@@ -11,6 +11,8 @@
   popt,
   nixosTests,
   libargon2,
+  makeBinaryWrapper,
+  systemd,
   withInternalArgon2 ? false,
 
   # Programs enabled by default upstream are implicitly enabled unless
@@ -78,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ (lib.mapAttrsToList (lib.flip lib.enableFeature)) programs;
 
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals rebuildMan [ asciidoctor ];
+  nativeBuildInputs = [ pkg-config makeBinaryWrapper ] ++ lib.optionals rebuildMan [ asciidoctor ];
   propagatedBuildInputs = [
     lvm2
     json_c
@@ -90,6 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  postFixup = ''
+    wrapProgram $bin/bin/cryptsetup --prefix LD_LIBRARY_PATH : ${systemd}/lib/cryptsetup
+  '';
+
   # The test [7] header backup in compat-test fails with a mysterious
   # "out of memory" error, even though tons of memory is available.
   # Issue filed upstream: https://gitlab.com/cryptsetup/cryptsetup/-/issues/763
