From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] empty-epsilon: pin to C++17
Date: Tue, 20 Oct 2026 19:06:08 +0000
Message-ID: <576506.patch.da32ad2933a1@nixpkgs.nixlore.dev>
In-Reply-To: <576506@nixpkgs.nixlore.dev>
References: <576506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576506/commits/da32ad2933a1c0581b5a7e0c7654ed8ff9222ec0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 defaults to C++20, where std::filesystem::path::u8string()
returns std::u8string, which EmptyEpsilon's string and logging helpers
don't accept. Apply the upstream commit that sets CMAKE_CXX_STANDARD 17
(https://github.com/daid/EmptyEpsilon/pull/2867). The patch will stop
applying once a release includes it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/em/empty-epsilon/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/em/empty-epsilon/package.nix b/pkgs/by-name/em/empty-epsilon/package.nix
index 0ec610733fd7..092c19cf8d53 100644
--- a/pkgs/by-name/em/empty-epsilon/package.nix
+++ b/pkgs/by-name/em/empty-epsilon/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   sfml,
   libx11,
@@ -73,6 +74,15 @@ stdenv.mkDerivation {
     hash = "sha256-JsHFwbt4VGsgaZz9uxEmwzZGfkYTNsIZTKkpvCCmI48=";
   };
 
+  patches = [
+    # Pin C++17: GCC 16 defaults to C++20, where path::u8string() returns std::u8string
+    (fetchpatch2 {
+      name = "force-cxx17.patch";
+      url = "https://github.com/daid/EmptyEpsilon/commit/0b60486eefc1f54b7048d0d8a46bc1d2dc25ee3b.patch?full_index=1";
+      hash = "sha256-bCeickV9Ob+I8QItKCDALuzMdnlOY2uA9Sl9eM4Pin8=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     serious-proton
