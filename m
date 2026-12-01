From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sg-323: add updateScript
Date: Tue, 01 Dec 2026 17:56:40 +0000
Message-ID: <596204.patch.34c6b5b1a15d@nixpkgs.nixlore.dev>
In-Reply-To: <596204@nixpkgs.nixlore.dev>
References: <596204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596204/commits/34c6b5b1a15d0d8e3e8717091e9f29a18c729075
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sg-323/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index 74eba4a8c2fb..ed237298c2fd 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -15,6 +15,7 @@
   libxinerama,
   libxrandr,
   libxtst,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -96,6 +97,8 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postInstall
     '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Ursa Major Stargate 323 reverb plugin";
     homepage = "https://github.com/greyboxaudio/SG-323";
