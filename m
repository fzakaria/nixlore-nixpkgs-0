From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: add gettext to nativeBuildInputs
Date: Sun, 22 Feb 2026 13:01:30 +0000
Message-ID: <493023.patch.b7e62e3e7325@nixpkgs.nixlore.dev>
In-Reply-To: <493023@nixpkgs.nixlore.dev>
References: <493023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493023/commits/b7e62e3e73256c62db9d0d2f3250bea01b69fd71
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `gettext` package is required in order to build and install the libc
message catalogs.

Previously, glibc was falling back to the C locale, even though the
default locale has been changed (e.g. to de_DE.UTF-8):
```
rm: das Entfernen von 'file' ist nicht möglich: No such file or directory
```

With this change, the whole string will be translated to the desired
locale:
```
rm: das Entfernen von 'file' ist nicht möglich: Datei oder Verzeichnis nicht gefunden
```

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/development/libraries/glibc/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index d7a384b00539..eb7f9fa9c9eb 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -33,6 +33,7 @@
   libpng ? null,
   libidn2,
   bison,
+  gettext,
   python3Minimal,
 }:
 
@@ -237,6 +238,7 @@ stdenv.mkDerivation (
     depsBuildBuild = [ buildPackages.stdenv.cc ];
     nativeBuildInputs = [
       bison
+      gettext
       python3Minimal
     ]
     ++ extraNativeBuildInputs;
