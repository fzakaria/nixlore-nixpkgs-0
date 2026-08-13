From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] timidity: add versionCheckHook
Date: Thu, 13 Aug 2026 21:07:30 +0000
Message-ID: <552424.patch.d7ec7f510c35@nixpkgs.nixlore.dev>
In-Reply-To: <552424@nixpkgs.nixlore.dev>
References: <552424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552424/commits/d7ec7f510c353f73aa6d4b044efe511b28b7360c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timidity/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ti/timidity/package.nix b/pkgs/by-name/ti/timidity/package.nix
index f70fbcb6931a..0a7b4e7d2f9b 100644
--- a/pkgs/by-name/ti/timidity/package.nix
+++ b/pkgs/by-name/ti/timidity/package.nix
@@ -8,6 +8,7 @@
   ncurses,
   alsa-lib,
   buildPackages,
+  versionCheckHook,
 
   ## Additional optional output modes
   enableVorbis ? false,
@@ -121,6 +122,11 @@ stdenv.mkDerivation (finalAttrs: {
     chmod -Rh a+rX $out/share/timidity/
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   passthru.tests = nixosTests.timidity;
 
   meta = {
