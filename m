From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqmi: fix cross compiling
Date: Sun, 03 May 2026 15:29:27 +0000
Message-ID: <516136.patch.4a24b9b7f1e8@nixpkgs.nixlore.dev>
In-Reply-To: <516136@nixpkgs.nixlore.dev>
References: <516136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516136/commits/4a24b9b7f1e8af2f30dac879e4e708ab83b29780
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build-time dependency gi-docgen found: NO (tried pkgconfig)
---
 pkgs/by-name/li/libqmi/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libqmi/package.nix b/pkgs/by-name/li/libqmi/package.nix
index 9496dfd36be8..8bfe1370ccdd 100644
--- a/pkgs/by-name/li/libqmi/package.nix
+++ b/pkgs/by-name/li/libqmi/package.nix
@@ -41,6 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bJbNfnKVJuhy/6EJgu5b7t6vxNTex/5heTzMzTzVREw=";
   };
 
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config # for finding build-time dependencies
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
