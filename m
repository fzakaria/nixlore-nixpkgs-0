From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stuntrally: fix mygui build with gcc 16
Date: Tue, 24 Nov 2026 00:41:14 +0000
Message-ID: <592358.patch.ee106b150ce4@nixpkgs.nixlore.dev>
In-Reply-To: <592358@nixpkgs.nixlore.dev>
References: <592358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592358/commits/ee106b150ce4f3cb440d6c993bffda9a80c429df
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stuntrally/mygui.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/stuntrally/mygui.nix b/pkgs/by-name/st/stuntrally/mygui.nix
index f3d323368b6d..74d7154a3e95 100644
--- a/pkgs/by-name/st/stuntrally/mygui.nix
+++ b/pkgs/by-name/st/stuntrally/mygui.nix
@@ -32,6 +32,10 @@ stdenv.mkDerivation {
     substituteInPlace CMakeLists.txt \
       --replace-fail 'cmake_minimum_required(VERSION 2.6)' \
                      'cmake_minimum_required(VERSION 3.10)'
+
+    # std::allocator<void>::const_pointer was removed in C++20
+    substituteInPlace MyGUIEngine/include/MyGUI_Allocator.h \
+      --replace-fail "typename std::allocator<void>::const_pointer = 0" "const void* = 0"
   '';
 
   nativeBuildInputs = [
