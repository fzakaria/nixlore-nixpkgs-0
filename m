From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vte: fix parameterized build without systemd support
Date: Fri, 27 Mar 2026 22:12:52 +0000
Message-ID: <504237.patch.2370a39a4fcc@nixpkgs.nixlore.dev>
In-Reply-To: <504237@nixpkgs.nixlore.dev>
References: <504237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504237/commits/2370a39a4fccf8f06bd2663b36fbb256eda6cdbd
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vte/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vt/vte/package.nix b/pkgs/by-name/vt/vte/package.nix
index fba620e727d1..710b78aaa85c 100644
--- a/pkgs/by-name/vt/vte/package.nix
+++ b/pkgs/by-name/vt/vte/package.nix
@@ -117,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "app" withApp)
     (lib.mesonBool "gtk3" (gtkVersion == "3"))
     (lib.mesonBool "gtk4" (gtkVersion == "4"))
-    (lib.mesonBool "_systemd" (!systemdSupport))
+    (lib.mesonBool "_systemd" systemdSupport)
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # -Bsymbolic-functions is not supported on darwin
