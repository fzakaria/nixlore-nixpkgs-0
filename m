From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] libcbor: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:57 +0000
Message-ID: <447520.patch.fb48947778b1@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/fb48947778b17ad393f82d3e628b5702ff1bb9a5
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcbor/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcbor/package.nix b/pkgs/by-name/li/libcbor/package.nix
index c2445e7d8965..bdfe9c20c3c8 100644
--- a/pkgs/by-name/li/libcbor/package.nix
+++ b/pkgs/by-name/li/libcbor/package.nix
@@ -45,7 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Tests are restricted while pkgsStatic.cmocka is broken. Tracked at:
   # https://github.com/NixOS/nixpkgs/issues/213623
-  doCheck = !stdenv.hostPlatform.isStatic && stdenv.hostPlatform == stdenv.buildPlatform;
+  doCheck =
+    !stdenv.hostPlatform.isStatic
+    && stdenv.hostPlatform == stdenv.buildPlatform
+    # cygwin tests fail to link
+    && !stdenv.hostPlatform.isCygwin;
 
   nativeCheckInputs = [ cmocka ];
 
