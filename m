From: "Joost Nieuwenhuijse" <joost@newhouse.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surge-XT: Fix build failure with cmake 4
Date: Sun, 02 Nov 2025 10:11:06 +0000
Message-ID: <457761.patch.855458b9069a@nixpkgs.nixlore.dev>
In-Reply-To: <457761@nixpkgs.nixlore.dev>
References: <457761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457761/commits/855458b9069af6d96e06dccdbd4b4e8a8a3bf9c0
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surge-XT/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
index 3cc5357ef96c..4a08ccfd11db 100644
--- a/pkgs/by-name/su/surge-XT/package.nix
+++ b/pkgs/by-name/su/surge-XT/package.nix
@@ -69,6 +69,10 @@ stdenv.mkDerivation rec {
   # see https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991747333
   postPatch = ''
     export XDG_DOCUMENTS_DIR=$(mktemp -d)
+    
+    # Update required for cmake 4:
+    substituteInPlace libs/libsamplerate/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.1..3.18)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
   meta = with lib; {
