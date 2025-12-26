From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.os-prober: fix
Date: Fri, 26 Dec 2025 15:27:10 +0000
Message-ID: <474365.patch.31b2a7593ca4@nixpkgs.nixlore.dev>
In-Reply-To: <474365@nixpkgs.nixlore.dev>
References: <474365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474365/commits/31b2a7593ca44e7178ecafe4760bf4dca298911e
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/os-prober.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index ba0d484a3dcf..fa26be60aa49 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -105,10 +105,7 @@ import ./make-test-python.nix (
             libxml2.bin
             libxslt.bin
             nixos-artwork.wallpapers.simple-dark-gray-bottom
-            (nixos-rebuild-ng.override {
-              withNgSuffix = false;
-              withReexec = true;
-            })
+            nixos-rebuild-ng
             ntp
             perlPackages.ConfigIniFiles
             perlPackages.FileSlurp
