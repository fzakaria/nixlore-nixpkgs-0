From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httrack: 3.49.7 -> 3.49.14
Date: Sat, 25 Jul 2026 09:39:46 +0000
Message-ID: <545554.patch.4602bd9fdb6c@nixpkgs.nixlore.dev>
In-Reply-To: <545554@nixpkgs.nixlore.dev>
References: <545554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545554/commits/4602bd9fdb6cac17f049add558740edac733c0bb
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httrack/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/httrack/package.nix b/pkgs/by-name/ht/httrack/package.nix
index 56959795a99b..65da86966e47 100644
--- a/pkgs/by-name/ht/httrack/package.nix
+++ b/pkgs/by-name/ht/httrack/package.nix
@@ -5,20 +5,27 @@
   zlib,
   openssl,
   libiconv,
+  autoreconfHook,
+  autoconf-archive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.49.7";
+  version = "3.49.14";
   pname = "httrack";
 
   src = fetchFromGitHub {
     owner = "xroche";
     repo = "httrack";
     tag = finalAttrs.version;
-    hash = "sha256-GTNXTFU5a/c1F6dBE8iHOq4PyTgUhXrjLEE6FsPeJbQ=";
+    hash = "sha256-NP4i77DzD+4S0C8kpKPUX3EHfy4zAQoaXsYNmdHsbrQ=";
     fetchSubmodules = true;
   };
 
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+  ];
+
   buildInputs = [
     libiconv
     openssl
