From: "Lukas Nagel" <lukasnagel@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libqxp: fix build with gcc 16
Date: Thu, 01 Oct 2026 11:51:40 +0000
Message-ID: <568996.patch.6a73d8da175d@nixpkgs.nixlore.dev>
In-Reply-To: <568996@nixpkgs.nixlore.dev>
References: <568996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568996/commits/6a73d8da175d7bd9f899802e378ab63d3347763f
X-GitHub-Login: lukasngl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libqxp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libqxp/package.nix b/pkgs/by-name/li/libqxp/package.nix
index 1e464cece4f0..dc6c5a49c43e 100644
--- a/pkgs/by-name/li/libqxp/package.nix
+++ b/pkgs/by-name/li/libqxp/package.nix
@@ -28,6 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
     librevenge
   ];
 
+  env = {
+    CXXFLAGS = "-std=gnu++17";
+  };
+
   meta = {
     description = "QuarkXPress import library";
     homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libqxp";
