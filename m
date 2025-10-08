From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtrlib: fix build with CMake 4
Date: Wed, 08 Oct 2025 20:34:23 +0000
Message-ID: <450064.patch.2dca904c1d47@nixpkgs.nixlore.dev>
In-Reply-To: <450064@nixpkgs.nixlore.dev>
References: <450064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450064/commits/2dca904c1d47a06ae19a9dcfdb74c8e0e599c523
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtrlib/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/rt/rtrlib/package.nix b/pkgs/by-name/rt/rtrlib/package.nix
index 33f36a05685d..a0e4864079b4 100644
--- a/pkgs/by-name/rt/rtrlib/package.nix
+++ b/pkgs/by-name/rt/rtrlib/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
   postFixup = ''
     substituteInPlace "$out"/lib/pkgconfig/rtrlib.pc \
       --replace '=''${prefix}//' '=/'
