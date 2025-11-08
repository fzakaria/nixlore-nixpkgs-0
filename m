From: "flurie" <alex@flurie.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 3cpio: mark broken on darwin due to upstream bug
Date: Sat, 08 Nov 2025 19:38:41 +0000
Message-ID: <459851.patch.88478b7d3977@nixpkgs.nixlore.dev>
In-Reply-To: <459851@nixpkgs.nixlore.dev>
References: <459851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459851/commits/88478b7d39775a7e5e79bc0e9b031b79614d7a56
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3cpio/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/_3/_3cpio/package.nix b/pkgs/by-name/_3/_3cpio/package.nix
index fa55318dcb84..26502d94e2cf 100644
--- a/pkgs/by-name/_3/_3cpio/package.nix
+++ b/pkgs/by-name/_3/_3cpio/package.nix
@@ -5,6 +5,7 @@
   lzop,
   nix-update-script,
   rustPlatform,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,5 +32,8 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.jmbaur ];
     mainProgram = "3cpio";
+    # broken due to signature mismatch in libc crate on darwin:
+    # https://github.com/rust-lang/libc/issues/4360
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
