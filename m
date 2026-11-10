From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-tui: fix build with system libgit2
Date: Tue, 10 Nov 2026 20:08:33 +0000
Message-ID: <586354.patch.20504d2c862d@nixpkgs.nixlore.dev>
In-Reply-To: <586354@nixpkgs.nixlore.dev>
References: <586354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586354/commits/20504d2c862d91ae1a750e6fc1ba011340d34930
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi-tui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openapi-tui/package.nix b/pkgs/by-name/op/openapi-tui/package.nix
index 87226c89d2ed..5c4a02324cbe 100644
--- a/pkgs/by-name/op/openapi-tui/package.nix
+++ b/pkgs/by-name/op/openapi-tui/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  libgit2,
   oniguruma,
   openssl,
 }:
@@ -28,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
+    libgit2
     openssl
     oniguruma
   ];
