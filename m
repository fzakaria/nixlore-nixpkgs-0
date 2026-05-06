From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simbaplusplus: re-enable exceptions for z3 headers
Date: Wed, 06 May 2026 14:32:53 +0000
Message-ID: <517327.patch.588dd7135faf@nixpkgs.nixlore.dev>
In-Reply-To: <517327@nixpkgs.nixlore.dev>
References: <517327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517327/commits/588dd7135faf445510b5dcba8605c0e3f759930a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simbaplusplus/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/si/simbaplusplus/package.nix b/pkgs/by-name/si/simbaplusplus/package.nix
index 60542f9d6485..2df3e9ebda3d 100644
--- a/pkgs/by-name/si/simbaplusplus/package.nix
+++ b/pkgs/by-name/si/simbaplusplus/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'set(Z3_INCLUDE_DIRS “/usr/include”)' ""
   '';
 
+  # llvm-config --cxxflags exports -fno-exceptions, but z3's C++ headers require exception support.
+  env.NIX_CFLAGS_COMPILE = "-fexceptions";
+
   nativeBuildInputs = [
     cmake
   ];
