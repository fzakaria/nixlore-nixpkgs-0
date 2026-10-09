From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cxxtools: fix build
Date: Fri, 09 Oct 2026 20:44:03 +0000
Message-ID: <572237.patch.f22f718b490a@nixpkgs.nixlore.dev>
In-Reply-To: <572237@nixpkgs.nixlore.dev>
References: <572237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572237/commits/f22f718b490a6f37741fd4a9db4acba31e42d8a6
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 defaults to C++20, where std::allocator no longer provides the
reference/pointer member types, and printing a wchar_t* to a narrow
ostream is deleted. Apply the two upstream fixes for C++20.

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/cx/cxxtools/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/cx/cxxtools/package.nix b/pkgs/by-name/cx/cxxtools/package.nix
index bad3b441dcaf..0738d5b39d03 100644
--- a/pkgs/by-name/cx/cxxtools/package.nix
+++ b/pkgs/by-name/cx/cxxtools/package.nix
@@ -28,6 +28,16 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/maekitalo/cxxtools/commit/6e1439a108ce3892428e95f341f2d23ae32a590e.patch";
       hash = "sha256-ZnlbdWBjL9lEtNLEF/ZPa0IzvJ7i4xWI4GbY8KeA6A4=";
     })
+    # fix build with C++20 (GCC 16 default)
+    (fetchpatch {
+      url = "https://github.com/maekitalo/cxxtools/commit/354ddfecd33067d8aac339437defdcf0b8c32b68.patch";
+      excludes = [ "src/log.cpp" ]; # doesn't apply to 3.0, only silences enum-mixing warnings
+      hash = "sha256-ZmiSoDWmSPns1wiX4kNgU+khNm2ZtMfi8W9aMvDFlgc=";
+    })
+    (fetchpatch {
+      url = "https://github.com/maekitalo/cxxtools/commit/7de2501261ace60a5851af6ec3f1832ab25d4458.patch";
+      hash = "sha256-JhVIy9UYabvWBHPlPjZG8AjsDKdD0ehbBHQPL4TpvKc=";
+    })
   ];
 
   postPatch = ''
