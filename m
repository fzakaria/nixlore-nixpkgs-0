From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-compose: 2.39.4 -> 5.0.0
Date: Sun, 05 Oct 2025 16:20:15 +0000
Message-ID: <448898.patch.c4ef0b845276@nixpkgs.nixlore.dev>
In-Reply-To: <448898@nixpkgs.nixlore.dev>
References: <448898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448898/commits/c4ef0b8452763422384a26712efbf6c6a4b77e16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/compose.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/compose.nix b/pkgs/applications/virtualization/docker/compose.nix
index c02b5817bb1f..0c7e2792a62d 100644
--- a/pkgs/applications/virtualization/docker/compose.nix
+++ b/pkgs/applications/virtualization/docker/compose.nix
@@ -6,21 +6,16 @@
 
 buildGoModule rec {
   pname = "docker-compose";
-  version = "2.39.4";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "compose";
-    rev = "v${version}";
-    hash = "sha256-NDNyXK4E7TkviESHLp8M+OI56ME0Hatoi9eWjX+G1zo=";
+    tag = "v${version}";
+    hash = "sha256-7g9l9SBxPY3jMS3DWZNI/fhOZN1oZo1qkUfhMfbzAaM=";
   };
 
-  postPatch = ''
-    # entirely separate package that breaks the build
-    rm -rf pkg/e2e/
-  '';
-
-  vendorHash = "sha256-Uqzul9BiXHAJ1BxlOtRS68Tg71SDva6kg3tv7c6ar2E=";
+  vendorHash = "sha256-COfB0MLBMOfTdLbpShBkMOEule/1cu6Bo5lm1ieO/nA=";
 
   ldflags = [
     "-X github.com/docker/compose/v2/internal.Version=${version}"
