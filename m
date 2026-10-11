From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] deskflow: drop dead legacytests invocation and doc postInstall step
Date: Sun, 11 Oct 2026 22:08:07 +0000
Message-ID: <572984.patch.b6a246fb19a3@nixpkgs.nixlore.dev>
In-Reply-To: <572984@nixpkgs.nixlore.dev>
References: <572984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572984/commits/b6a246fb19a35ef12e4d4dc623726e4643f9c0cf
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream v1.27.0 removes the standalone `legacytests` binary (its
cases are now covered by ctest) and moves README.md/doc/user/configuration.md
to docs/Readme.md and docs/Configuration.md, which the upstream CMake
install installs automatically. Drop the checkPhase invocation and
postInstall step that reference the old layout ahead of the version
bump.
---
 pkgs/by-name/de/deskflow/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index eb0ac58bd12a..9455fe9cfd3b 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -122,15 +122,10 @@ stdenv.mkDerivation (finalAttrs: {
     export QT_QPA_PLATFORM=offscreen
     ctest --test-dir  "src/unittests" --output-on-failure \
       --exclude-regex "OSX(KeyState|Clipboard)Tests"
-    ./bin/legacytests
 
     runHook postCheck
   '';
 
-  postInstall = ''
-    install -Dm644 ../README.md ../doc/user/configuration.md -t $out/share/doc/deskflow
-  '';
-
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
