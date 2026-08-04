From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper-cpp: 1.8.7 -> 1.9.2
Date: Tue, 04 Aug 2026 21:12:49 +0000
Message-ID: <549296.patch.8d43d7f8d173@nixpkgs.nixlore.dev>
In-Reply-To: <549296@nixpkgs.nixlore.dev>
References: <549296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549296/commits/8d43d7f8d17371d1fb68f9145bb60858db481275
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisper-cpp/package.nix | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index e5f39ebf045b..92cdc0e71576 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -81,13 +81,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "whisper-cpp";
-  version = "1.8.7";
+  version = "1.9.2";
 
   src = fetchFromGitHub {
     owner = "ggml-org";
     repo = "whisper.cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hzgO2IqV1+JQjiYBBmFSOLfp1BgH0DgU0TZyO7OzFHE=";
+    hash = "sha256-tW3UkERd/4PLpjSObBkZVqJPzue70oGeLDNiQDTDwSU=";
   };
 
   # The upstream download script tries to download the models to the
@@ -96,15 +96,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   # the models to the current directory of where it is being run from.
   patches = [ ./download-models.patch ];
 
-  postPatch = ''
-    for target in examples/{bench,command,cli,quantize,server,stream,talk-llama}/CMakeLists.txt; do
-      if ! grep -q -F 'install('; then
-        echo 'install(TARGETS ''${TARGET} RUNTIME)' >> $target
-        ${lib.optionalString stdenv.hostPlatform.isDarwin "echo 'install(TARGETS whisper.coreml LIBRARY)' >> src/CMakeLists.txt"}
-      fi
-    done
-  '';
-
   nativeBuildInputs = [
     cmake
     git
@@ -185,14 +176,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
     "$out/bin/whisper-cli" --help >/dev/null
+    "$out/bin/parakeet-cli" --help >/dev/null
     runHook postInstallCheck
   '';
 
-  postFixup = ''
-    substituteInPlace $out/lib/pkgconfig/whisper.pc \
-      --replace-fail '//' '/'
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
