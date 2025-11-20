From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-all-features: fix build error
Date: Thu, 20 Nov 2025 10:49:50 +0000
Message-ID: <463442.patch.6138d9847c10@nixpkgs.nixlore.dev>
In-Reply-To: <463442@nixpkgs.nixlore.dev>
References: <463442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463442/commits/6138d9847c101bc36b83514ba330d7fb0535c9f9
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-all-features/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-all-features/package.nix b/pkgs/by-name/ca/cargo-all-features/package.nix
index fd8ecb5d28d4..3c21481999e4 100644
--- a/pkgs/by-name/ca/cargo-all-features/package.nix
+++ b/pkgs/by-name/ca/cargo-all-features/package.nix
@@ -13,6 +13,11 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-pHwQq6/KGCIYm3Q63YbUit6yUjwEFnpBJCE6lpGBcZc=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/settings.rs \
+      --replace-fail 'cmd.env("RUSTFLAGS", "-Cinstrument-coverage");' '''
+  '';
+
   cargoHash = "sha256-tAwU7vJLp4KLzYAEbtSpNKbZBz+hBdAiIkUD/A5CpwI=";
 
   meta = with lib; {
