From: "Andreas Wendleder" <andreas.wendleder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libngspice: fix build on Darwin with Clang
Date: Thu, 22 Jan 2026 09:48:25 +0000
Message-ID: <482632.patch.bd907828adfc@nixpkgs.nixlore.dev>
In-Reply-To: <482632@nixpkgs.nixlore.dev>
References: <482632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482632/commits/bd907828adfcb5779de5310d2a84307a5835c01b
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply patch to remove redundant is_compound specialization in cppduals.
This resolves a compilation error on macOS where the specialization
conflicts with the standard library's type traits.
---
 pkgs/by-name/li/libngspice/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/li/libngspice/package.nix b/pkgs/by-name/li/libngspice/package.nix
index 88a053851a55..8ea656c325cc 100644
--- a/pkgs/by-name/li/libngspice/package.nix
+++ b/pkgs/by-name/li/libngspice/package.nix
@@ -21,6 +21,24 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8arYq6woKKe3HaZkEd6OQGUk518wZuRnVUOcSQRC1zQ=";
   };
 
+  patches = [
+    (builtins.toFile "fix-cppduals.patch" ''
+      --- a/src/include/cppduals/duals/dual
+      +++ b/src/include/cppduals/duals/dual
+      @@ -485,10 +485,6 @@ struct is_arithmetic<duals::dual<T>> : is_arithmetic<T> {};
+
+       #endif // CPPDUALS_ENABLE_IS_ARITHMETIC
+
+      -/// Duals are compound types.
+      -template <class T>
+      -struct is_compound<duals::dual<T>> : true_type {};
+      -
+       // Modification of std::numeric_limits<> per
+       // C++03 17.4.3.1/1, and C++11 18.3.2.3/1.
+       template <class T>
+    '')
+  ];
+
   nativeBuildInputs = [
     flex
     bison
