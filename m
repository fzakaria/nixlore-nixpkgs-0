From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] libsForQt5.kconfig: unsplit bin output
Date: Sun, 08 Feb 2026 18:01:38 +0000
Message-ID: <488406.patch.a14618e475d1@nixpkgs.nixlore.dev>
In-Reply-To: <488406@nixpkgs.nixlore.dev>
References: <488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488406/commits/a14618e475d12e513d70cf12aaee2579cc3d1540
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks with the new wrapping and executables in libexec.
---
 pkgs/development/libraries/kde-frameworks/kconfig.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/kde-frameworks/kconfig.nix b/pkgs/development/libraries/kde-frameworks/kconfig.nix
index ea992b7b52d8..25bd8d183090 100644
--- a/pkgs/development/libraries/kde-frameworks/kconfig.nix
+++ b/pkgs/development/libraries/kde-frameworks/kconfig.nix
@@ -7,6 +7,7 @@
 
 mkDerivation {
   pname = "kconfig";
+  outputs = [ "out" "dev" ];
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [ qttools ];
   propagatedBuildInputs = [ qtbase ];
