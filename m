From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] osmo-ggsn: 1.14.0 -> 1.15.0
Date: Thu, 20 Aug 2026 20:01:36 +0000
Message-ID: <554801.patch.07d1d6a089e0@nixpkgs.nixlore.dev>
In-Reply-To: <554801@nixpkgs.nixlore.dev>
References: <554801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554801/commits/07d1d6a089e008214ad59006500443485d0b803d
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmo-ggsn/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osmo-ggsn/package.nix b/pkgs/by-name/os/osmo-ggsn/package.nix
index 626f691decab..5551f035003d 100644
--- a/pkgs/by-name/os/osmo-ggsn/package.nix
+++ b/pkgs/by-name/os/osmo-ggsn/package.nix
@@ -5,17 +5,18 @@
   autoreconfHook,
   pkg-config,
   libosmocore,
+  libosmo-netif,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osmo-ggsn";
-  version = "1.14.0";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "osmocom";
     repo = "osmo-ggsn";
     rev = finalAttrs.version;
-    hash = "sha256-/t5BqZYbeQb2Aea7fSJSJ4ZY2kG/6BtqHeCfFdfo4VA=";
+    hash = "sha256-KBD5uD5W10WGaUypWDFQIRp32AQfRpeeYEKy3TuPmWg=";
   };
 
   postPatch = ''
@@ -29,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libosmocore
+    libosmo-netif
   ];
 
   enableParallelBuilding = true;
