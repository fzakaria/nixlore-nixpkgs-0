From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inspectrum: fix build on cmake 4
Date: Tue, 04 Nov 2025 01:38:31 +0000
Message-ID: <458311.patch.b3bdf5d99b6d@nixpkgs.nixlore.dev>
In-Reply-To: <458311@nixpkgs.nixlore.dev>
References: <458311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458311/commits/b3bdf5d99b6d3e3d1590ebfb667d04a680bb34bb
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inspectrum/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/in/inspectrum/package.nix b/pkgs/by-name/in/inspectrum/package.nix
index 2e6a8cb81eea..0920670493dd 100644
--- a/pkgs/by-name/in/inspectrum/package.nix
+++ b/pkgs/by-name/in/inspectrum/package.nix
@@ -21,11 +21,17 @@ gnuradioMinimal.pkgs.mkDerivation rec {
     sha256 = "sha256-yY2W2hQpj8TIxiQBSbQHq0J16n74OfIwMDxFt3mLZYc=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [
     cmake
     qt5.wrapQtAppsHook
     pkg-config
   ];
+
   buildInputs = [
     fftwFloat
     liquid-dsp
