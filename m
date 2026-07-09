From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty: work around `ld64` hardening issue
Date: Thu, 09 Jul 2026 09:22:42 +0000
Message-ID: <539908.patch.83cc719d53c5@nixpkgs.nixlore.dev>
In-Reply-To: <539908@nixpkgs.nixlore.dev>
References: <539908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539908/commits/83cc719d53c59fea985d96aaa0f9105b8b49c3fc
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitty/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index b9483acf8a76..9795d74cdc06 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -45,6 +45,8 @@
   makeBinaryWrapper,
   darwin,
   cairo,
+  # TODO: Clean up on `staging`.
+  llvmPackages,
 }:
 
 with python3Packages;
@@ -117,6 +119,8 @@ buildPythonApplication rec {
     imagemagick
     libicns # For the png2icns tool.
     darwin.autoSignDarwinBinariesHook
+    # TODO: Clean up on `staging`.
+    llvmPackages.lld
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     wayland-scanner
@@ -153,6 +157,10 @@ buildPythonApplication rec {
     CGO_ENABLED = 0;
     GOFLAGS = "-trimpath";
     GOTOOLCHAIN = "local";
+  }
+  # TODO: Clean up on `staging`.
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_CFLAGS_LINK = "-fuse-ld=lld";
   };
 
   configurePhase = ''
