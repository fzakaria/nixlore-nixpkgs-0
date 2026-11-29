From: "Zackary Loevseth" <307867630+ZackaryLoevseth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] freeswitch: 1.11.1 -> 1.11.4
Date: Sun, 29 Nov 2026 14:40:25 +0000
Message-ID: <595060.patch.2ad9b588e48c@nixpkgs.nixlore.dev>
In-Reply-To: <595060@nixpkgs.nixlore.dev>
References: <595060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595060/commits/2ad9b588e48c8eb906673f187f9f4ad29cadd562
X-GitHub-Login: ZackaryLoevseth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/signalwire/freeswitch/releases/tag/v1.11.4
Assisted-by: Claude (Claude Opus 5.5)
---
 pkgs/by-name/fr/freeswitch/modules.nix | 1 -
 pkgs/by-name/fr/freeswitch/package.nix | 8 ++++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freeswitch/modules.nix b/pkgs/by-name/fr/freeswitch/modules.nix
index d7497d812ea0..f7c25478e9c4 100644
--- a/pkgs/by-name/fr/freeswitch/modules.nix
+++ b/pkgs/by-name/fr/freeswitch/modules.nix
@@ -99,7 +99,6 @@ in
     bv = mk "codecs/mod_bv" [ ];
     clearmode = mk "codecs/mod_clearmode" [ ];
     codec2 = mk "codecs/mod_codec2" [ ];
-    com_g729 = mk "codecs/mod_com_g729" [ ];
     dahdi_codec = mk "codecs/mod_dahdi_codec" [ ];
     g723_1 = mk "codecs/mod_g723_1" [ ];
     g729 = mk "codecs/mod_g729" [ ];
diff --git a/pkgs/by-name/fr/freeswitch/package.nix b/pkgs/by-name/fr/freeswitch/package.nix
index fca7d3cf288c..69f89f6f4810 100644
--- a/pkgs/by-name/fr/freeswitch/package.nix
+++ b/pkgs/by-name/fr/freeswitch/package.nix
@@ -21,6 +21,8 @@
   libsndfile,
   libtiff,
   libxcrypt,
+  miniupnpc,
+  libnatpmp,
   callPackage,
   modules ? null,
   nixosTests,
@@ -109,12 +111,12 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freeswitch";
-  version = "1.11.1";
+  version = "1.11.4";
   src = fetchFromGitHub {
     owner = "signalwire";
     repo = "freeswitch";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uXn5MLEsGPfRzTQJ/v3Tq1yXVIWZQwNQIyvZulMxSqU=";
+    hash = "sha256-Fm7ij50C6yt3zS7PlimU2w+XD4rcIFOYyo0WzuyRF/E=";
   };
 
   postPatch = ''
@@ -154,6 +156,8 @@ stdenv.mkDerivation (finalAttrs: {
     libtiff
     libuuid
     libxcrypt
+    miniupnpc
+    libnatpmp
   ]
   ++ lib.unique (lib.concatMap (mod: mod.inputs) enabledModules);
 
