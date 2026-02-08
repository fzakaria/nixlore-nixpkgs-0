From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/52] caja-with-extensions: fix inputs
Date: Sun, 08 Feb 2026 21:25:33 +0000
Message-ID: <488488.patch.86683adb502c@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/86683adb502c85fa434ecba82a3970572019a93c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caja-with-extensions/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caja-with-extensions/package.nix b/pkgs/by-name/ca/caja-with-extensions/package.nix
index 30724613c9d3..991880e57784 100644
--- a/pkgs/by-name/ca/caja-with-extensions/package.nix
+++ b/pkgs/by-name/ca/caja-with-extensions/package.nix
@@ -5,13 +5,13 @@
   wrapGAppsHook3,
   lndir,
   caja,
-  cajaExtensions,
+  mate,
   extensions ? [ ],
   useDefaultExtensions ? true,
 }:
 
 let
-  selectedExtensions = extensions ++ (lib.optionals useDefaultExtensions cajaExtensions);
+  selectedExtensions = extensions ++ (lib.optionals useDefaultExtensions mate.cajaExtensions);
 in
 stdenv.mkDerivation {
   pname = "${caja.pname}-with-extensions";
