From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vte: fix parameterized build without systemd support
Date: Sun, 29 Mar 2026 03:02:25 +0000
Message-ID: <504579.patch.87a1ce1cb35a@nixpkgs.nixlore.dev>
In-Reply-To: <504579@nixpkgs.nixlore.dev>
References: <504579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504579/commits/87a1ce1cb35abdf73d759dafe1a20ec47f374064
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2370a39a4fccf8f06bd2663b36fbb256eda6cdbd)
---
 pkgs/by-name/vt/vte/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vt/vte/package.nix b/pkgs/by-name/vt/vte/package.nix
index 9282bb97366b..3ac67ced5409 100644
--- a/pkgs/by-name/vt/vte/package.nix
+++ b/pkgs/by-name/vt/vte/package.nix
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "app" withApp)
     (lib.mesonBool "gtk3" (gtkVersion == "3"))
     (lib.mesonBool "gtk4" (gtkVersion == "4"))
-    (lib.mesonBool "_systemd" (!systemdSupport))
+    (lib.mesonBool "_systemd" systemdSupport)
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # -Bsymbolic-functions is not supported on darwin
