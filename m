From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weston: allow building without systemd
Date: Tue, 04 Aug 2026 14:12:37 +0000
Message-ID: <549158.patch.982ada9921df@nixpkgs.nixlore.dev>
In-Reply-To: <549158@nixpkgs.nixlore.dev>
References: <549158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549158/commits/982ada9921dfef329578d0c54f62f1deece36989
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weston/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/we/weston/package.nix b/pkgs/by-name/we/weston/package.nix
index 921656aae6ca..b0fee90cfe39 100644
--- a/pkgs/by-name/we/weston/package.nix
+++ b/pkgs/by-name/we/weston/package.nix
@@ -52,6 +52,8 @@
   xwaylandSupport ? true,
   libxcursor,
   xwayland,
+  systemd,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -142,6 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "shell-lua" luaSupport)
     (lib.mesonBool "test-junit-xml" false)
     (lib.mesonBool "xwayland" xwaylandSupport)
+    (lib.mesonBool "systemd" systemdSupport)
   ]
   ++ lib.optionals xwaylandSupport [
     (lib.mesonOption "xwayland-path" (lib.getExe xwayland))
