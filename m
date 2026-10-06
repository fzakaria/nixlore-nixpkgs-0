From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnuradio: use ctestCheckHook
Date: Tue, 06 Oct 2026 16:39:56 +0000
Message-ID: <570936.patch.7f548148c85c@nixpkgs.nixlore.dev>
In-Reply-To: <570936@nixpkgs.nixlore.dev>
References: <570936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570936/commits/7f548148c85c572df775ed685f6bb79464bdd116
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case we'll need to disable individual tests.
---
 pkgs/applications/radio/gnuradio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 006deac6b5ea..71f562155bd3 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -9,6 +9,7 @@
   pkg-config,
   volk,
   cppunit,
+  ctestCheckHook,
   orc,
   boost,
   spdlog,
@@ -446,6 +447,10 @@ stdenv.mkDerivation (finalAttrs: {
   # On darwin, it requires playing with DYLD_FALLBACK_LIBRARY_PATH to make if
   # find libgnuradio-runtim.3.*.dylib .
   doCheck = !stdenv.hostPlatform.isDarwin;
+  nativeCheckInputs = [
+    # To allow easier future test manipulations
+    ctestCheckHook
+  ];
   preCheck = ''
     export HOME=$(mktemp -d)
     export QT_QPA_PLATFORM=offscreen
