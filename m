From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brlaser: Fix build with CMake 4
Date: Wed, 08 Oct 2025 06:25:26 +0000
Message-ID: <449785.patch.d5f1cd134e2c@nixpkgs.nixlore.dev>
In-Reply-To: <449785@nixpkgs.nixlore.dev>
References: <449785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449785/commits/d5f1cd134e2c7aa2144a996806ee1ceb9881299c
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue: #445447

Closes #449475
---
 pkgs/by-name/br/brlaser/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/br/brlaser/package.nix b/pkgs/by-name/br/brlaser/package.nix
index 2cc36dd9d4ed..d8e568bc73e0 100644
--- a/pkgs/by-name/br/brlaser/package.nix
+++ b/pkgs/by-name/br/brlaser/package.nix
@@ -18,6 +18,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-a+TjLmjqBz0b7v6kW1uxh4BGzrYOQ8aMdVo4orZeMT4=";
   };
 
+  # Fix for CMake >= 4
+  # ref https://github.com/Owl-Maintain/brlaser/pull/43, not merged yet
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 3.1)" \
+      "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [
     cmake
     cups
