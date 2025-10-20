From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libusbgx: cleanup
Date: Mon, 20 Oct 2025 19:42:52 +0000
Message-ID: <453965.patch.d798f25f66e2@nixpkgs.nixlore.dev>
In-Reply-To: <453965@nixpkgs.nixlore.dev>
References: <453965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453965/commits/d798f25f66e2d62c5c5fe741756ceddcb5c0c841
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libusbgx/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libusbgx/package.nix b/pkgs/by-name/li/libusbgx/package.nix
index b482e3802a2c..22f14acaed79 100644
--- a/pkgs/by-name/li/libusbgx/package.nix
+++ b/pkgs/by-name/li/libusbgx/package.nix
@@ -5,21 +5,32 @@
   pkg-config,
   libconfig,
   autoreconfHook,
+  nix-update-script,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "libusbgx";
   version = "0.3.0";
+
   src = fetchFromGitHub {
     owner = "linux-usb-gadgets";
     repo = "libusbgx";
     tag = "libusbgx-v${finalAttrs.version}";
-    sha256 = "sha256-cG9hSv9TEs9+nfVtMrh88Gsg3P45aH+dr0d98hzqo0I=";
+    hash = "sha256-cG9hSv9TEs9+nfVtMrh88Gsg3P45aH+dr0d98hzqo0I=";
   };
+
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
-  buildInputs = [ libconfig ];
+
+  # Required by libusbgx.pc
+  propagatedBuildInputs = [ libconfig ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "C library encapsulating the kernel USB gadget-configfs userspace API functionality";
     homepage = "https://github.com/linux-usb-gadgets/libusbgx";
