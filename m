From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nihstro: fix build with cmake4
Date: Sun, 19 Oct 2025 05:55:34 +0000
Message-ID: <453439.patch.0e4cc17a363a@nixpkgs.nixlore.dev>
In-Reply-To: <453439@nixpkgs.nixlore.dev>
References: <453439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453439/commits/0e4cc17a363a4419cf9066c86af7cb7de916d2e2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nihstro/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ni/nihstro/package.nix b/pkgs/by-name/ni/nihstro/package.nix
index d6e962f799e8..c398f0179089 100644
--- a/pkgs/by-name/ni/nihstro/package.nix
+++ b/pkgs/by-name/ni/nihstro/package.nix
@@ -19,6 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZHgWyZFW7t2VTibH7WeuU8+I12bb95I9NcHI5s4U3VU=";
   };
 
+  postPatch = ''
+    # CMake 2.6 is deprecated and is no longer supported by CMake > 4
+    # inline of https://github.com/neobrain/nihstro/pull/71
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.6)" \
+        "cmake_minimum_required(VERSION 3.5)"
+  '';
+
   strictDeps = true;
 
   nativeBuildInputs = [
