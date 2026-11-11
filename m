From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvmm: fix build with system sqlite
Date: Wed, 11 Nov 2026 18:43:15 +0000
Message-ID: <586852.patch.745780f56fdc@nixpkgs.nixlore.dev>
In-Reply-To: <586852@nixpkgs.nixlore.dev>
References: <586852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586852/commits/745780f56fdcd96cefd725e977c74e4ccbc42b0f
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvmm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openvmm/package.nix b/pkgs/by-name/op/openvmm/package.nix
index d04e9770be6f..3437a5c74718 100644
--- a/pkgs/by-name/op/openvmm/package.nix
+++ b/pkgs/by-name/op/openvmm/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   openssl,
   protobuf,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage {
@@ -31,6 +32,7 @@ rustPlatform.buildRustPackage {
   ];
   buildInputs = [
     openssl
+    sqlite
   ];
 
   cargoHash = "sha256-u0E09yFssd71wUS1BD766ztDImauu90T/jIWOb2v0mE=";
