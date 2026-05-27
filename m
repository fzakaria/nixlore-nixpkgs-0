From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espresso: fix build
Date: Wed, 27 May 2026 20:30:51 +0000
Message-ID: <524997.patch.86126347f944@nixpkgs.nixlore.dev>
In-Reply-To: <524997@nixpkgs.nixlore.dev>
References: <524997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524997/commits/86126347f9440a580255d975d65c687f9b7f7010
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
