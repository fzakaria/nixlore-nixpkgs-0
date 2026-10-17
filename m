From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] librist: 0.2.11 -> 0.2.20
Date: Sat, 17 Oct 2026 14:16:00 +0000
Message-ID: <575279.patch.f1ccc3458e8f@nixpkgs.nixlore.dev>
In-Reply-To: <575279@nixpkgs.nixlore.dev>
References: <575279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575279/commits/f1ccc3458e8f85425d41db1119a38c9ebe6d814b
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librist/no-brew-darwin.diff | 14 --------------
 pkgs/by-name/li/librist/package.nix         | 15 ++++++---------
 2 files changed, 6 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/by-name/li/librist/no-brew-darwin.diff

diff --git a/pkgs/by-name/li/librist/no-brew-darwin.diff b/pkgs/by-name/li/librist/no-brew-darwin.diff
deleted file mode 100644
index dce4a5c4c628..000000000000
--- a/pkgs/by-name/li/librist/no-brew-darwin.diff
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/meson.build b/meson.build
-index 05d00b3..b923958 100755
---- a/meson.build
-+++ b/meson.build
-@@ -39,7 +39,8 @@ deps = []
- platform_files = []
- inc = []
- inc += include_directories('.', 'src', 'include/librist', 'include', 'contrib')
--if (host_machine.system() == 'darwin')
-+if (host_machine.system() == 'darwin'
-+    and find_program('brew', required : false).found())
- 	r = run_command('brew', '--prefix', check: true)
- 	brewoutput = r.stdout().strip()
- 	inc += include_directories(brewoutput + '/include')
diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index 36f1b3c8d5b2..6c91041fb47d 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -9,6 +9,7 @@
   cjson,
   cmocka,
   mbedtls,
+  lz4,
 
   # for passthru.tests
   ffmpeg-headless,
@@ -17,22 +18,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "librist";
-  version = "0.2.11";
+  version = "0.2.20";
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "rist";
     repo = "librist";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-xWqyQl3peB/ENReMcDHzIdKXXCYOJYbhhG8tcSh36dY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TaO1vQsJ/sJ/YFW7Ykv9HywsrtEy/3R4+BfxS1v/ZBY=";
   };
 
-  # avoid rebuild on Linux for now
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    # https://code.videolan.org/rist/librist/-/issues/192
-    ./no-brew-darwin.diff
-  ];
-
   outputs = [
     "out"
     "dev"
@@ -51,11 +46,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = lib.mapAttrsToList lib.mesonBool {
     test = finalAttrs.finalPackage.doCheck;
+    fallback_builtin = false;
   };
 
   buildInputs = [
     cjson
     mbedtls
+    lz4
   ];
 
   checkInputs = [ cmocka ];
