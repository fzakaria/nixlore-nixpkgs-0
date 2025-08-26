From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] widevine-cdm: fix build
Date: Tue, 26 Aug 2025 08:23:19 +0000
Message-ID: <437048.patch.86ddc0ac36d5@nixpkgs.nixlore.dev>
In-Reply-To: <437048@nixpkgs.nixlore.dev>
References: <437048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437048/commits/86ddc0ac36d5f3413a16c1036ab9fc37f45dad26
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zipfile simply disappeared from the CDN. Use the archive.org copy
for now to unbreak the build.

See https://github.com/NixOS/nixpkgs/issues/435671.

(cherry picked from commit c577a4f0588042b6c6e30e9a2f267a6e3ebb97fe)
---
 pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix b/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix
index 00c1b625c32d..ae16e951c666 100644
--- a/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix
+++ b/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix
@@ -9,7 +9,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "4.10.2891.0";
 
   src = fetchzip {
-    url = "https://dl.google.com/widevine-cdm/${finalAttrs.version}-linux-x64.zip";
+    # The download 404s
+    url = "https://web.archive.org/web/20250725071306/https://dl.google.com/widevine-cdm/4.10.2891.0-linux-x64.zip";
     hash = "sha256-ZO6FmqJUnB9VEJ7caJt58ym8eB3/fDATri3iOWCULRI=";
     stripRoot = false;
   };
