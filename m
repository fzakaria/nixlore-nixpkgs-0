From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pizauth: fix systemd units substitutions
Date: Tue, 16 Jun 2026 09:53:00 +0000
Message-ID: <532263.patch.be69d504b6b4@nixpkgs.nixlore.dev>
In-Reply-To: <532263@nixpkgs.nixlore.dev>
References: <532263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532263/commits/be69d504b6b4853cb92a321a899bdd94e5f4904a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should have been part of 4b0398fd2c8205ce10c81aef2f1b63cadd75241a.

(cherry picked from commit 49091d78a4df7a536c4aa0f385f7481833999db6)
---
 pkgs/by-name/pi/pizauth/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pi/pizauth/package.nix b/pkgs/by-name/pi/pizauth/package.nix
index 953a3fe1932c..0af0150531aa 100644
--- a/pkgs/by-name/pi/pizauth/package.nix
+++ b/pkgs/by-name/pi/pizauth/package.nix
@@ -19,6 +19,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-9cDVbDCb8vY6KxreyiMX3gp13bXZpxTQOwYbk6TEVpc=";
 
+  preConfigure = ''
+    substituteInPlace lib/systemd/user/pizauth.service \
+      --replace-fail /usr/bin/ ''${!outputBin}/bin/
+  '';
+
   postInstall = ''
     make PREFIX=$out install ${lib.optionalString stdenv.hostPlatform.isLinux "install-systemd"}
   '';
