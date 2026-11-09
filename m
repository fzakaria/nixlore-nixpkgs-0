From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autokuma: fix build
Date: Mon, 09 Nov 2026 20:01:57 +0000
Message-ID: <585667.patch.30996ce3944f@nixpkgs.nixlore.dev>
In-Reply-To: <585667@nixpkgs.nixlore.dev>
References: <585667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585667/commits/30996ce3944f955519156ce251ab673afffa83b9
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autokuma/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/autokuma/package.nix b/pkgs/by-name/au/autokuma/package.nix
index 91ae57319a83..8db8ff6cbc8f 100644
--- a/pkgs/by-name/au/autokuma/package.nix
+++ b/pkgs/by-name/au/autokuma/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   pkg-config,
   openssl,
+  libgit2,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,7 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   patches = [ ./no-doctest.patch ];
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    libgit2
+  ];
 
   postInstall = ''
     mv $out/bin/crdgen $out/bin/autokuma-crdgen
