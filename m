From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmpi: ensure that fortran .mod files are in dev output
Date: Mon, 30 Mar 2026 13:40:27 +0000
Message-ID: <505003.patch.9a4da9a6c940@nixpkgs.nixlore.dev>
In-Reply-To: <505003@nixpkgs.nixlore.dev>
References: <505003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505003/commits/9a4da9a6c940047e86735870c52f9c6b858831e1
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmpi/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
index 20fc9b74502f..67a0d62ef13b 100644
--- a/pkgs/by-name/op/openmpi/package.nix
+++ b/pkgs/by-name/op/openmpi/package.nix
@@ -199,6 +199,10 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       find $out/lib/ -name "*.la" -exec rm -f \{} \;
 
+      # Fortran .mod files end up in bin output.
+      # Force all headers into the dev output .
+      moveToOutput "include/" "''${!outputDev}"
+
       # The main wrapper that all the rest of the commonly used binaries are
       # symlinked to
       moveToOutput "bin/opal_wrapper" "''${!outputDev}"
