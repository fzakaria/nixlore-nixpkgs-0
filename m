From: "FlameFlag" <git@ps1.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: drop `openssl_1_1` from distro builds
Date: Wed, 06 May 2026 13:21:39 +0000
Message-ID: <517309.patch.83a871a83e93@nixpkgs.nixlore.dev>
In-Reply-To: <517309@nixpkgs.nixlore.dev>
References: <517309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517309/commits/83a871a83e93715cca2743b2c2b2189f4c3c2a51
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignore the missing OpenSSL 1.1 libraries from `discord_dispatch.node`
instead, since that module is effectively unused in practice

Co-authored-by: dtomvan <51440893+dtomvan@users.noreply.github.com>
---
 .../instant-messengers/discord/linux.nix          | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 22a815d4f3f7..cf5ec0193b11 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -49,7 +49,6 @@
   libgbm,
   nspr,
   nss,
-  openssl_1_1,
   pango,
   systemdLibs,
   libappindicator-gtk3,
@@ -231,11 +230,10 @@ stdenv.mkDerivation (finalAttrs: {
     nss
   ]
   # The new distro layout ships prebuilt `.node` modules:
-  # discord_dispatch is linked against openssl 1.1, discord_voice against libpulseaudio
-  ++ lib.optionals isDistro [
-    openssl_1_1
-    libpulseaudio
-  ];
+  # discord_dispatch is linked against openssl 1.1, discord_voice against libpulseaudio.
+  # Ignore the missing dependency on insecure openssl_1_1: discord_dispatch is
+  # effectively unused in practice.
+  ++ lib.optionals isDistro [ libpulseaudio ];
 
   strictDeps = true;
 
@@ -243,6 +241,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit libPath;
 
+  autoPatchelfIgnoreMissingDeps = lib.optionals isDistro [
+    "libssl.so.1.1"
+    "libcrypto.so.1.1"
+  ];
+
   installPhase = ''
     runHook preInstall
 
