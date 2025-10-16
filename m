From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msnake: fix build failure with cmake 4
Date: Thu, 16 Oct 2025 20:30:07 +0000
Message-ID: <452717.patch.4d4cf8fa3c92@nixpkgs.nixlore.dev>
In-Reply-To: <452717@nixpkgs.nixlore.dev>
References: <452717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452717/commits/4d4cf8fa3c9238e9b1684d496d7fa309004d0b67
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ms/msnake/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ms/msnake/package.nix b/pkgs/by-name/ms/msnake/package.nix
index 430fb2553639..fac1933ab265 100644
--- a/pkgs/by-name/ms/msnake/package.nix
+++ b/pkgs/by-name/ms/msnake/package.nix
@@ -18,6 +18,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5q3yT7amPF+SSvO6/eUU7IiK0k6f3nme9YYBUobSuuo=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 2.8.4)" \
+      "cmake_minimum_required(VERSION 4.0)"
+  '';
+
   nativeBuildInputs = [
     cmake
   ];
