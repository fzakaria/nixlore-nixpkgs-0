From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fverb: mark broken on darwin-aarch64
Date: Wed, 12 Nov 2025 13:33:10 +0000
Message-ID: <460925.patch.d2e6934be6cb@nixpkgs.nixlore.dev>
In-Reply-To: <460925@nixpkgs.nixlore.dev>
References: <460925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460925/commits/d2e6934be6cb11347b51e525e86c76a5dfdf1e69
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fv/fverb/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fv/fverb/package.nix b/pkgs/by-name/fv/fverb/package.nix
index 01a2151a5846..101c171b07d9 100644
--- a/pkgs/by-name/fv/fverb/package.nix
+++ b/pkgs/by-name/fv/fverb/package.nix
@@ -32,5 +32,8 @@ stdenv.mkDerivation {
     license = licenses.bsd2;
     maintainers = [ maintainers.magnetophon ];
     platforms = platforms.unix;
+    # clang++: error: unsupported option '-mfpu=' for target 'arm64-apple-darwin'
+    # clang++: error: unsupported option '-mfloat-abi=' for target 'arm64-apple-darwin'
+    broken = stdenv.isDarwin && stdenv.isAarch64;
   };
 }
