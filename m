From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] govee2mqtt: fix build with system sqlite
Date: Tue, 10 Nov 2026 16:23:22 +0000
Message-ID: <586226.patch.485b54ad59d3@nixpkgs.nixlore.dev>
In-Reply-To: <586226@nixpkgs.nixlore.dev>
References: <586226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586226/commits/485b54ad59d389813d8df54ba1adc67c694d8a58
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/govee2mqtt/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/govee2mqtt/package.nix b/pkgs/by-name/go/govee2mqtt/package.nix
index 5775bb365380..439f2cc417b9 100644
--- a/pkgs/by-name/go/govee2mqtt/package.nix
+++ b/pkgs/by-name/go/govee2mqtt/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   openssl,
   pkg-config,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -30,7 +31,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    sqlite
+  ];
 
   postInstall = ''
     mkdir -p $out/share/govee2mqtt/
