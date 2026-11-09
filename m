From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speech-denoiser: fix build with meson 1.12
Date: Mon, 09 Nov 2026 21:57:51 +0000
Message-ID: <585724.patch.0ad0867c4e9b@nixpkgs.nixlore.dev>
In-Reply-To: <585724@nixpkgs.nixlore.dev>
References: <585724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585724/commits/0ad0867c4e9bc8efe37ef3aa1098d462559de4fb
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meson >= 1.12 resolves the hardcoded 'build/manifest.ttl' string passed to
install_data() inside the build directory, so installation fails with:

  ERROR: Tried to install something that isn't a file:
  '/build/source/build/build/manifest.ttl'

Install the configure_file() output by reference instead. Upstream has been
inactive since 2018, so patch it in postPatch. Also switch the deprecated
--replace to --replace-fail.

Hydra: https://hydra.nixos.org/build/352538907
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sp/speech-denoiser/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/speech-denoiser/package.nix b/pkgs/by-name/sp/speech-denoiser/package.nix
index 18fae30b1450..1e0ddedd02e0 100644
--- a/pkgs/by-name/sp/speech-denoiser/package.nix
+++ b/pkgs/by-name/sp/speech-denoiser/package.nix
@@ -50,9 +50,13 @@ stdenv.mkDerivation {
 
   mesonFlags = [ "--prefix=${placeholder "out"}/lib/lv2" ];
 
+  # Install the generated manifest.ttl by reference; Meson >= 1.12 resolves the
+  # hardcoded 'build/manifest.ttl' string inside the build dir and fails.
   postPatch = ''
     substituteInPlace meson.build \
-      --replace "cc.find_library('rnnoise-nu',dirs: meson.current_source_dir() + '/rnnoise/.libs/',required : true)" "cc.find_library('rnnoise-nu', required : true)"
+      --replace-fail "cc.find_library('rnnoise-nu',dirs: meson.current_source_dir() + '/rnnoise/.libs/',required : true)" "cc.find_library('rnnoise-nu', required : true)" \
+      --replace-fail "configure_file(input" "manifest_ttl = configure_file(input" \
+      --replace-fail "'build/manifest.ttl'" "manifest_ttl"
   '';
 
   meta = {
