From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] unzip: Fix build with gcc-15
Date: Thu, 31 Jul 2025 00:43:53 +0000
Message-ID: <429719.patch.88b848ca71a8@nixpkgs.nixlore.dev>
In-Reply-To: <429719@nixpkgs.nixlore.dev>
References: <429719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429719/commits/88b848ca71a8561be457b3e83ace14e2cc7a6501
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unzip/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/un/unzip/package.nix b/pkgs/by-name/un/unzip/package.nix
index 7a2f8fc8bd33..ebcc3d27c351 100644
--- a/pkgs/by-name/un/unzip/package.nix
+++ b/pkgs/by-name/un/unzip/package.nix
@@ -86,6 +86,11 @@ stdenv.mkDerivation rec {
       sha256 = "67ab260ae6adf8e7c5eda2d1d7846929b43562943ec4aff629bd7018954058b1";
     });
 
+  # gcc-15 uses c23 standard, which removed non-prototype function declarations.
+  postPatch = ''
+    sed -i '/localtime()/ d' unix/unxcfg.h
+  '';
+
   nativeBuildInputs = [ bzip2 ];
   buildInputs = [ bzip2 ] ++ lib.optional enableNLS libnatspec;
 
