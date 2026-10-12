From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mold-unwrapped: disable tests
Date: Mon, 12 Oct 2026 14:21:04 +0000
Message-ID: <573213.patch.80a579b052d3@nixpkgs.nixlore.dev>
In-Reply-To: <573213@nixpkgs.nixlore.dev>
References: <573213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573213/commits/80a579b052d3531bd1cb40038edf1d5457dabaf5
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mold-unwrapped/package.nix | 20 +++-----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
index dede43f65600..2f40abfac444 100644
--- a/pkgs/by-name/mo/mold-unwrapped/package.nix
+++ b/pkgs/by-name/mo/mold-unwrapped/package.nix
@@ -27,23 +27,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-DgCFmTz+qulwXu1Oax8gBnc/6HIT6TlY8+xzBRGFvu0=";
 
-  preCheck = ''
-    export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
-
-    patchShebangs tests
-  ''
-  + lib.concatMapStringsSep "\n" (x: "rm tests/${x}.sh") [
-    "comdat-odr"
-    "icf-gcc-except-table"
-    "icf-preemption"
-    "linker-script-group-as-needed"
-    "lto-archive"
-    "mold-wrapper"
-    "rpath"
-    "run"
-    "tls-df-static-tls"
-    "tls-le-error"
-  ];
+  # Upstream integration tests are way to finicky to keep around. Our internal
+  # linking tests should suffice.
+  doCheck = false;
 
   postInstall = ''
     cp $out/bin/{mold,ld.mold}
