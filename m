From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.libmpack: fix build
Date: Sat, 25 Jul 2026 03:38:38 +0000
Message-ID: <545475.patch.23c0677f5901@nixpkgs.nixlore.dev>
In-Reply-To: <545475@nixpkgs.nixlore.dev>
References: <545475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545475/commits/23c0677f59016a07045685bd32470d40569c086b
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmpack/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libmpack/package.nix b/pkgs/by-name/li/libmpack/package.nix
index 3e50880ecde5..ca0a865dd807 100644
--- a/pkgs/by-name/li/libmpack/package.nix
+++ b/pkgs/by-name/li/libmpack/package.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0rai5djdkjz7bsn025k5489in7r1amagw1pib0z4qns6b52kiar2";
   };
 
+  preBuild = lib.optionalString stdenv.hostPlatform.isStatic ''
+    mkdir -p build/release/src build/release/test/deps/tap
+  '';
+
   makeFlags = [
     "LIBTOOL=${libtool}/bin/libtool"
     "PREFIX=$(out)"
