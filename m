From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libnice: enable tests
Date: Tue, 08 Sep 2026 17:48:29 +0000
Message-ID: <561344.patch.2ba30f5255bd@nixpkgs.nixlore.dev>
In-Reply-To: <561344@nixpkgs.nixlore.dev>
References: <561344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561344/commits/2ba30f5255bd73a82ce609a6efbdda5a278c5838
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnice/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
index 663b0b07d080..3bb3672769a2 100644
--- a/pkgs/by-name/li/libnice/package.nix
+++ b/pkgs/by-name/li/libnice/package.nix
@@ -58,6 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace docs/reference/libnice/meson.build \
       --replace-fail "version: '<1.30', " ""
+  ''
+  # Manually remove failing tests until we have disabledTests for meson
+  # The failures are due to the sandbox restricting network sockets
+  + ''
+    substituteInPlace tests/meson.build \
+      --replace-fail "'test-slow-resolving'," "" \
+      --replace-fail "'test-set-port-range'," ""
   '';
 
   nativeBuildInputs = [
@@ -100,9 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib_debug = false;
   };
 
-  # Tests are flaky
-  # see https://github.com/NixOS/nixpkgs/pull/53293#issuecomment-453739295
-  doCheck = false;
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   passthru = {
     updateScript = nix-update-script { };
