From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] klystrack: Maintain abit
Date: Tue, 02 Sep 2025 09:53:22 +0000
Message-ID: <439485.patch.42ca2cc0b86b@nixpkgs.nixlore.dev>
In-Reply-To: <439485@nixpkgs.nixlore.dev>
References: <439485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439485/commits/42ca2cc0b86bd6779e909fd6592ec1813cd0a643
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rec -> finalAttrs
- sha256 -> hash
- Use pkg-config instead of sdl2-config
- Enable strictDeps
- Add runHook calls in overridden installPhase
- Drop meta-wide "with lib"
---
 pkgs/by-name/kl/klystrack/package.nix | 33 +++++++++++++++++++--------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/kl/klystrack/package.nix b/pkgs/by-name/kl/klystrack/package.nix
index 99ffd257649b..7573e2a42ea7 100644
--- a/pkgs/by-name/kl/klystrack/package.nix
+++ b/pkgs/by-name/kl/klystrack/package.nix
@@ -8,38 +8,47 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "klystrack";
   version = "1.7.6";
 
   src = fetchFromGitHub {
     owner = "kometbomb";
     repo = "klystrack";
-    tag = version;
+    tag = finalAttrs.version;
     fetchSubmodules = true;
-    sha256 = "1h99sm2ddaq483hhk2s3z4bjbgn0d2h7qna7l7qq98wvhqix8iyz";
+    hash = "sha256-30fUI4abo4TxoUdZfKBowL4lF/lDiwnhQASr1kTVKcE=";
   };
 
   # https://github.com/kometbomb/klystrack/commit/6dac9eb5e75801ce4dec1d8b339f78e3df2f54bc fixes build but doesn't apply as-is, just patch in the flag
   # Make embedded date reproducible
+  # Use pkg-config instead of sdl2-config
   postPatch = ''
     substituteInPlace Makefile \
       --replace-fail '-DUSESDL_IMAGE' '-DUSESDL_IMAGE -DUSESDL_RWOPS'
 
     substituteInPlace Makefile klystron/Makefile \
       --replace-fail 'date' 'date --date @$(SOURCE_DATE_EPOCH)'
+
+    substituteInPlace klystron/common.mk klystron/tools/makebundle/Makefile \
+      --replace-fail 'sdl2-config' 'pkg-config sdl2 SDL2_image'
   '';
 
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   buildInputs = [
     SDL2
     SDL2_image
   ];
-  nativeBuildInputs = [ pkg-config ];
 
   patches = [
     (fetchpatch {
       url = "https://github.com/kometbomb/klystrack/commit/bb537595d02140176831c4a1b8e9121978b32d22.patch";
-      sha256 = "06gl9q0jwg039kpxb13lg9x0k59s11968qn4lybgkadvzmhxkgmi";
+      hash = "sha256-sb7ZYf27qfmWp8RiZFIIOpUJenp0hNXvTAM8LgFO9Bk=";
     })
   ];
 
@@ -55,6 +64,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm755 bin.release/klystrack $out/bin/klystrack
 
     mkdir -p $out/lib/klystrack
@@ -65,14 +76,16 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/applications
     substitute linux/klystrack.desktop $out/share/applications/klystrack.desktop \
       --replace "klystrack %f" "$out/bin/klystrack %f"
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Chiptune tracker";
     homepage = "https://kometbomb.github.io/klystrack";
-    license = licenses.mit;
-    maintainers = with maintainers; [ suhr ];
-    platforms = platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ suhr ];
+    platforms = lib.platforms.linux;
     mainProgram = "klystrack";
   };
-}
+})
