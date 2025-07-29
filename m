From: "Daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-index: add missing `command-not-found.nu` file in $out/etc/profile.d
Date: Tue, 29 Jul 2025 18:30:01 +0000
Message-ID: <429431.patch.ac80b59fb9f0@nixpkgs.nixlore.dev>
In-Reply-To: <429431@nixpkgs.nixlore.dev>
References: <429431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429431/commits/ac80b59fb9f0123e555933bf737a15db13e912b5
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-index/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/package-management/nix-index/default.nix b/pkgs/tools/package-management/nix-index/default.nix
index 6ec589774219..36aba06ad9e3 100644
--- a/pkgs/tools/package-management/nix-index/default.nix
+++ b/pkgs/tools/package-management/nix-index/default.nix
@@ -32,6 +32,9 @@ rustPlatform.buildRustPackage rec {
     substituteInPlace command-not-found.sh \
       --subst-var out
     install -Dm555 command-not-found.sh -t $out/etc/profile.d
+    substituteInPlace command-not-found.nu \
+      --subst-var out
+    install -Dm555 command-not-found.nu -t $out/etc/profile.d
   '';
 
   meta = with lib; {
