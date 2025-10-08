From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siesta: fix build with cmake4
Date: Wed, 08 Oct 2025 09:41:45 +0000
Message-ID: <449839.patch.386171f24a95@nixpkgs.nixlore.dev>
In-Reply-To: <449839@nixpkgs.nixlore.dev>
References: <449839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449839/commits/386171f24a955bd9d85c0508aae0b46e54d82f96
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/chemistry/siesta/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/chemistry/siesta/default.nix b/pkgs/applications/science/chemistry/siesta/default.nix
index 2a10942d8880..348fdaee60f4 100644
--- a/pkgs/applications/science/chemistry/siesta/default.nix
+++ b/pkgs/applications/science/chemistry/siesta/default.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   NIX_LDFLAGS = "-lm";
 
   cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
     "-DCMAKE_INSTALL_LIBDIR=lib"
   ];
