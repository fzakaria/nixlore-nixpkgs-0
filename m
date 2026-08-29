From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] gprbuild-boot: Mark broken on darwin
Date: Sat, 29 Aug 2026 00:48:28 +0000
Message-ID: <557566.patch.322b1c8ca4e2@nixpkgs.nixlore.dev>
In-Reply-To: <557566@nixpkgs.nixlore.dev>
References: <557566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557566/commits/322b1c8ca4e2f99863ed8e2c16a2d57d19824b83
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e27d7aa3b7894be6dc8865ab05d9e0e18d1dd2fd)
---
 pkgs/development/ada-modules/gprbuild/boot.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
index 0f8227d50d35..f23628f37b7a 100644
--- a/pkgs/development/ada-modules/gprbuild/boot.nix
+++ b/pkgs/development/ada-modules/gprbuild/boot.nix
@@ -110,5 +110,11 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.sternenseemann ];
     platforms = lib.platforms.all;
+    # gprbuild-boot builds on darwin, but `gprconfig` stack overflows whenever
+    # it runs during the enumeration of available toolchains
+    # This doesn't seem to be a problem with our compiler definition `./nixpkgs-gnat.xml`
+    # as a gprbuild system without that configuration also stack faults.
+    # Maybe a linker issue?
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
