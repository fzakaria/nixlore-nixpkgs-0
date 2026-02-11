From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-compose: 2.39.4 -> 2.40.3
Date: Wed, 11 Feb 2026 17:19:37 +0000
Message-ID: <489478.patch.ff705c04bbdd@nixpkgs.nixlore.dev>
In-Reply-To: <489478@nixpkgs.nixlore.dev>
References: <489478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489478/commits/ff705c04bbddef5c053b5e04c520005abdc6d4f4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/docker/compose/releases/tag/v2.40.0
https://github.com/docker/compose/releases/tag/v2.40.1
https://github.com/docker/compose/releases/tag/v2.40.2
https://github.com/docker/compose/security/advisories/GHSA-gv8h-7v7w-r22q

Fixes: CVE-2025-62725
---
 pkgs/applications/virtualization/docker/compose.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/compose.nix b/pkgs/applications/virtualization/docker/compose.nix
index 817943d35c0b..cda2c957bbef 100644
--- a/pkgs/applications/virtualization/docker/compose.nix
+++ b/pkgs/applications/virtualization/docker/compose.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "docker-compose";
-  version = "2.39.4";
+  version = "2.40.3";
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "compose";
     rev = "v${version}";
-    hash = "sha256-NDNyXK4E7TkviESHLp8M+OI56ME0Hatoi9eWjX+G1zo=";
+    hash = "sha256-wLzuCNhW0/mpFf6FtgbRk+CnGkrafLx9y2idpjBk6xU=";
   };
 
   postPatch = ''
@@ -20,7 +20,7 @@ buildGoModule rec {
     rm -rf pkg/e2e/
   '';
 
-  vendorHash = "sha256-Uqzul9BiXHAJ1BxlOtRS68Tg71SDva6kg3tv7c6ar2E=";
+  vendorHash = "sha256-a9p8SxvUgnvkavFSBsIM65fNPx2jL/RCo78c6pgp5po=";
 
   ldflags = [
     "-X github.com/docker/compose/v2/internal.Version=${version}"
