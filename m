From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixodbc: fix license
Date: Wed, 07 Oct 2026 20:48:20 +0000
Message-ID: <571497.patch.0ef19a7e2257@nixpkgs.nixlore.dev>
In-Reply-To: <571497@nixpkgs.nixlore.dev>
References: <571497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571497/commits/0ef19a7e22578d3eeceeddbeebb8b7fedfb926ee
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unixodbc/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unixodbc/package.nix b/pkgs/by-name/un/unixodbc/package.nix
index 0bd77295c661..61e98b2a908d 100644
--- a/pkgs/by-name/un/unixodbc/package.nix
+++ b/pkgs/by-name/un/unixodbc/package.nix
@@ -29,7 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/lurcher/unixODBC/releases/tag/v${finalAttrs.version}";
     description = "ODBC driver manager for Unix";
     homepage = "https://www.unixodbc.org/";
-    license = lib.licenses.lgpl2;
+    license = with lib.licenses; [
+      lgpl21Plus # "All libraries" according to README
+      gpl2Plus # "All programs" according to README
+      lgpl2Plus # v2 in some file headers
+    ];
     maintainers = with lib.maintainers; [ hythera ];
     platforms = lib.platforms.unix;
   };
