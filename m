From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] perlPackages.CryptDSA: 1.17 -> 1.20
Date: Sun, 17 May 2026 20:31:15 +0000
Message-ID: <521363.patch.99f9750ce27a@nixpkgs.nixlore.dev>
In-Reply-To: <521363@nixpkgs.nixlore.dev>
References: <521363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521363/commits/99f9750ce27ac400348c5fce263e9986f6a3470a
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/520810 / CVE-2026-8704
Fixes https://github.com/NixOS/nixpkgs/issues/520847 / CVE-2026-8700

https://metacpan.org/release/TIMLEGGE/Crypt-DSA-1.20/source/Changes
---
 pkgs/top-level/perl-packages.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c61581aba40d..0215ae6b6f69 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7079,12 +7079,17 @@ with self;
 
   CryptDSA = buildPerlPackage {
     pname = "Crypt-DSA";
-    version = "1.17";
+    version = "1.20";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AD/ADAMK/Crypt-DSA-1.17.tar.gz";
-      hash = "sha256-0bhYX2v3RvduXcXaNkHTJe1la8Ll80S1RRS1XDEAmgM=";
+      url = "mirror://cpan/authors/id/T/TI/TIMLEGGE/Crypt-DSA-1.20.tar.gz";
+      hash = "sha256-5emOyFc3M5oogbmjN0RjmxvME12xNbyalrUupE0hjk0=";
     };
     propagatedBuildInputs = [
+      ConvertASN1
+      ConvertPEM
+      CryptDES_EDE3
+      CryptSysRandom
+      CryptURandom
       DataBuffer
       DigestSHA1
       FileWhich
