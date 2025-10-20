From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libusbgx: 0-unstable-2021-10-31 -> 0.3.0
Date: Mon, 20 Oct 2025 19:42:51 +0000
Message-ID: <453965.patch.20cf2c448a55@nixpkgs.nixlore.dev>
In-Reply-To: <453965@nixpkgs.nixlore.dev>
References: <453965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453965/commits/20cf2c448a55d00a05884827aa6ac4192753afb9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libusbgx/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libusbgx/package.nix b/pkgs/by-name/li/libusbgx/package.nix
index bdec752d21f2..b482e3802a2c 100644
--- a/pkgs/by-name/li/libusbgx/package.nix
+++ b/pkgs/by-name/li/libusbgx/package.nix
@@ -6,14 +6,14 @@
   libconfig,
   autoreconfHook,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libusbgx";
-  version = "0-unstable-2021-10-31";
+  version = "0.3.0";
   src = fetchFromGitHub {
     owner = "linux-usb-gadgets";
     repo = "libusbgx";
-    rev = "060784424609d5a4e3bce8355f788c93f09802a5";
-    sha256 = "172qh8gva17jr18ldhf9zi960w2bqzmp030w6apxq57c9nv6d8k7";
+    tag = "libusbgx-v${finalAttrs.version}";
+    sha256 = "sha256-cG9hSv9TEs9+nfVtMrh88Gsg3P45aH+dr0d98hzqo0I=";
   };
   nativeBuildInputs = [
     autoreconfHook
@@ -30,4 +30,4 @@ stdenv.mkDerivation {
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
-}
+})
