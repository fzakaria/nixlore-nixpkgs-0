From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/39] dart.flutter-secure-storage-linux: enable strictDeps, enable structuredAttrs
Date: Sun, 13 Sep 2026 16:10:25 +0000
Message-ID: <562933.patch.f02d947b137e@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/f02d947b137e4f36602fe17918c6b9b6b5640433
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter-secure-storage-linux/default.nix                  | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
index 761a57b3c922..237acac96286 100644
--- a/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation {
     libgpg-error
   ];
 
+  strictDeps = true;
+
   installPhase = ''
     runHook preInstall
 
@@ -38,4 +40,6 @@ stdenv.mkDerivation {
 
     runHook postInstall
   '';
+
+  __structuredAttrs = true;
 }
