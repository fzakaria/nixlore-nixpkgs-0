From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] zita-convolver: use fetchzip
Date: Mon, 22 Dec 2025 03:00:45 +0000
Message-ID: <473151.patch.e60059263575@nixpkgs.nixlore.dev>
In-Reply-To: <473151@nixpkgs.nixlore.dev>
References: <473151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473151/commits/e60059263575de28823acd1529b1ff58c3cbc851
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b4f93c9e155cff33e39e7a1705518e0e94ecdbcc)
---
 pkgs/by-name/zi/zita-convolver/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zi/zita-convolver/package.nix b/pkgs/by-name/zi/zita-convolver/package.nix
index 5a2d0f923e90..8fb6faabfa63 100644
--- a/pkgs/by-name/zi/zita-convolver/package.nix
+++ b/pkgs/by-name/zi/zita-convolver/package.nix
@@ -1,16 +1,17 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchzip,
   fftwFloat,
 }:
 
 stdenv.mkDerivation rec {
   pname = "zita-convolver";
   version = "4.0.3";
-  src = fetchurl {
-    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
-    sha256 = "0prji66p86z2bzminywkwchr5bfgxcg2i8y803pydd1hzf2198cs";
+
+  src = fetchzip {
+    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/zita-convolver-4.0.3.tar.bz2";
+    hash = "sha256-f8a3sLcN6GMPV/8E/faqMYkJdUa7WqmQBrehH6kCJtc=";
   };
 
   buildInputs = [ fftwFloat ];
