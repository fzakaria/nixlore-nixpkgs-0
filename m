From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nettee: fix build with cmake4
Date: Wed, 31 Dec 2025 19:30:12 +0000
Message-ID: <475702.patch.7bf69020c234@nixpkgs.nixlore.dev>
In-Reply-To: <475702@nixpkgs.nixlore.dev>
References: <475702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475702/commits/7bf69020c234919d32db39b0c033daf6b385aa37
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nettee/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ne/nettee/package.nix b/pkgs/by-name/ne/nettee/package.nix
index 5528cd19bc55..d0ff55435ebd 100644
--- a/pkgs/by-name/ne/nettee/package.nix
+++ b/pkgs/by-name/ne/nettee/package.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./fix-cmake-output.patch ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 2.8)" "cmake_minimum_required (VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   # additional shell scripts require accudate (not in nixpkgs)
