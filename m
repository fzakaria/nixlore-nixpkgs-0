From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] davix: fix build on darwin
Date: Mon, 15 Dec 2025 18:26:35 +0000
Message-ID: <471093.patch.f3a668ee61a8@nixpkgs.nixlore.dev>
In-Reply-To: <471093@nixpkgs.nixlore.dev>
References: <471093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471093/commits/f3a668ee61a803323d40c6b64a5d16eae1189152
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davix/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/da/davix/package.nix b/pkgs/by-name/da/davix/package.nix
index db1ac97a07ac..2e1b357a6c58 100644
--- a/pkgs/by-name/da/davix/package.nix
+++ b/pkgs/by-name/da/davix/package.nix
@@ -12,6 +12,7 @@
   curl,
   gsoap,
   rapidjson,
+  zlib,
   enableTools ? true,
   # Use libcurl instead of libneon
   # Note that the libneon used is bundled in the project
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
     libxml2
     openssl
     rapidjson
+    zlib
   ]
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) libuuid
   ++ lib.optional enableThirdPartyCopy gsoap;
@@ -74,6 +76,9 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  # Transitive dependency of gsoap (only supports static library builds)
+  env.NIX_LDFLAGS = "-lz";
+
   meta = {
     description = "Toolkit for Http-based file management";
 
