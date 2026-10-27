From: "Jonas de Faria Alves" <jonasfa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] android-cli: fix gcc linking affecting aarch64-linux
Date: Tue, 27 Oct 2026 14:37:16 +0000
Message-ID: <579676.patch.f323e437c9ea@nixpkgs.nixlore.dev>
In-Reply-To: <579676@nixpkgs.nixlore.dev>
References: <579676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579676/commits/f323e437c9ea94037109597a3442db9f671d460e
X-GitHub-Login: jonasfa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-cli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
index ab133b7a21ca..82e69d3c255c 100644
--- a/pkgs/by-name/an/android-cli/package.nix
+++ b/pkgs/by-name/an/android-cli/package.nix
@@ -43,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     autoPatchelfHook
   ];
 
+  buildInputs = lib.optionals (with stdenv.hostPlatform; isLinux && isAarch64) [
+    stdenv.cc.cc.lib
+  ];
+
   dontConfigure = true;
   dontBuild = true;
 
