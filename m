From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] committed: fix build with system libgit2
Date: Tue, 10 Nov 2026 01:43:45 +0000
Message-ID: <585841.patch.b189bede06a7@nixpkgs.nixlore.dev>
In-Reply-To: <585841@nixpkgs.nixlore.dev>
References: <585841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585841/commits/b189bede06a76dfe018a1425ea760f11e8ccd0a2
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/committed/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
index 2d0d4cf87f4d..18375d8b5304 100644
--- a/pkgs/by-name/co/committed/package.nix
+++ b/pkgs/by-name/co/committed/package.nix
@@ -5,6 +5,8 @@
   versionCheckHook,
   nix-update-script,
   git,
+  libgit2,
+  pkg-config,
 }:
 let
   version = "1.1.11";
@@ -22,6 +24,10 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-qV5WaszJ/VeC6XkgBim3IRmDCU7ieAIGl7Vr5t1F8Ow=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libgit2 ];
+
   nativeCheckInputs = [
     git
   ];
