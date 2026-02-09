From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pciutils: split (only) man output
Date: Mon, 09 Feb 2026 12:21:56 +0000
Message-ID: <488708.patch.21a1f598cae7@nixpkgs.nixlore.dev>
In-Reply-To: <488708@nixpkgs.nixlore.dev>
References: <488708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488708/commits/21a1f598cae7bc18ab974e641d0be0ba24fa90b9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pciutils/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pc/pciutils/package.nix b/pkgs/by-name/pc/pciutils/package.nix
index 3a316599f559..24363a4c5de0 100644
--- a/pkgs/by-name/pc/pciutils/package.nix
+++ b/pkgs/by-name/pc/pciutils/package.nix
@@ -49,6 +49,15 @@ stdenv.mkDerivation (finalAttrs: {
     "install-lib"
   ];
 
+  # Since this package doesn't use an autotools generated configure script,
+  # splitting the dev or lib outputs produces incorrect files, evident by e.g
+  # pkg-config files which point to wrong paths. manual pages OTH are moved to
+  # the $man outputs naturally by stdenv.
+  outputs = [
+    "out"
+    "man"
+  ];
+
   postInstall = ''
     # Remove update-pciids as it won't work on nixos
     rm $out/sbin/update-pciids $out/man/man8/update-pciids.8
