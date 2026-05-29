From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espresso: fix build
Date: Fri, 29 May 2026 13:39:14 +0000
Message-ID: <525576.patch.3d2d2e85e3f2@nixpkgs.nixlore.dev>
In-Reply-To: <525576@nixpkgs.nixlore.dev>
References: <525576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525576/commits/3d2d2e85e3f2ccdd99597744628d9e698054dacb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86126347f9440a580255d975d65c687f9b7f7010)
---
 pkgs/by-name/es/espresso/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/es/espresso/package.nix b/pkgs/by-name/es/espresso/package.nix
index 1acbff192c8d..1ce6e8a5c848 100644
--- a/pkgs/by-name/es/espresso/package.nix
+++ b/pkgs/by-name/es/espresso/package.nix
@@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-z5By57VbmIt4sgRgvECnLbZklnDDWUA6fyvWVyXUzsI=";
   };
 
+  postPatch = ''
+    substituteInPlace utility/port.h \
+      --replace-fail "VOID_HACK srandom();" "VOID_HACK srandom(unsigned int __seed);"
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   doCheck = true;
