From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnupg: enable strictDeps
Date: Wed, 12 Aug 2026 11:58:36 +0000
Message-ID: <551848.patch.0141ab595e3b@nixpkgs.nixlore.dev>
In-Reply-To: <551848@nixpkgs.nixlore.dev>
References: <551848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551848/commits/0141ab595e3b4b5a9bb65123b7726fcf1c8577be
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/24.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index 06a1d0967a8e..7a919a2f688b 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -6,6 +6,7 @@
   buildPackages,
   pkg-config,
   texinfo,
+  bashNonInteractive,
   gettext,
   libassuan,
   libgcrypt,
@@ -56,6 +57,7 @@ stdenv.mkDerivation rec {
     libgpg-error
   ];
   buildInputs = [
+    bashNonInteractive
     gettext
     libassuan
     libgcrypt
@@ -76,6 +78,8 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals withTpm2Tss [ tpm2-tss ];
 
+  strictDeps = true;
+
   # FreePG (https://freepg.org) is a set of commonly-used patches for GnuPG that
   # have not been merged upstream. It is used by Arch Linux, Debian, Fedora and
   # NixOS, and is maintained by Andrew Gallagher.
