From: "aware70" <7832566+aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grive2: fix build with cmake 4
Date: Sat, 15 Nov 2025 17:17:25 +0000
Message-ID: <461980.patch.a7487b5aed7f@nixpkgs.nixlore.dev>
In-Reply-To: <461980@nixpkgs.nixlore.dev>
References: <461980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461980/commits/a7487b5aed7f82af937a553cd48488d44d3446c6
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grive2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gr/grive2/package.nix b/pkgs/by-name/gr/grive2/package.nix
index c5e2b90c4390..49bc32435d9b 100644
--- a/pkgs/by-name/gr/grive2/package.nix
+++ b/pkgs/by-name/gr/grive2/package.nix
@@ -34,6 +34,11 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'cmake_minimum_required(VERSION 2.8)' 'cmake_minimum_required(VERSION 3.10)'
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
