From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knot-resolver_5: fix tests with cmocka 2
Date: Fri, 09 Jan 2026 21:18:44 +0000
Message-ID: <478538.patch.5b18de7d8e68@nixpkgs.nixlore.dev>
In-Reply-To: <478538@nixpkgs.nixlore.dev>
References: <478538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478538/commits/5b18de7d8e686dfb8374ce51b096209ad563c7ff
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to: https://github.com/NixOS/nixpkgs/pull/467954
Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/kn/knot-resolver_5/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/kn/knot-resolver_5/package.nix b/pkgs/by-name/kn/knot-resolver_5/package.nix
index ad7af52005f6..1bc541bb9498 100644
--- a/pkgs/by-name/kn/knot-resolver_5/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_5/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   # native deps.
   runCommand,
   pkg-config,
@@ -47,6 +48,15 @@ let
       "dev"
     ];
 
+    patches = [
+      (fetchpatch {
+        # https://gitlab.nic.cz/knot/knot-resolver/-/merge_requests/1772
+        url = "https://gitlab.nic.cz/knot/knot-resolver/-/commit/f4eaf8e69cc9839f68b613d0be10103e05c57fe9.patch";
+        hash = "sha256-u/YQ85Jb5OxV8G3HeVPQUw0cmA+TLIDPze9mreqJGL4=";
+        excludes = [ "daemon/ratelimiting.test/tests.inc.c" ];
+      })
+    ];
+
     # Path fixups for the NixOS service.
     postPatch = ''
       patch meson.build <<EOF
