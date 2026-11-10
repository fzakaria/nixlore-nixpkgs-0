From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-vine: fix build with system aws-lc
Date: Tue, 10 Nov 2026 17:46:32 +0000
Message-ID: <586282.patch.583e147f0978@nixpkgs.nixlore.dev>
In-Reply-To: <586282@nixpkgs.nixlore.dev>
References: <586282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586282/commits/583e147f09787bc5591566fc913502ba07b7c62d
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-vine/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/jj/jj-vine/package.nix b/pkgs/by-name/jj/jj-vine/package.nix
index d998475024b8..9d5169270786 100644
--- a/pkgs/by-name/jj/jj-vine/package.nix
+++ b/pkgs/by-name/jj/jj-vine/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromCodeberg,
+  pkg-config,
+  aws-lc,
   jujutsu,
   git,
   writableTmpDirAsHomeHook,
@@ -23,6 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-7j/eWCc5PvllLYSyC2CcL+R5xxDqqfjdhQ/xtb2b3rE=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
   nativeCheckInputs = [
     jujutsu
     git
