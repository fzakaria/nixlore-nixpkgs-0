From: "Emil Fresk" <emil.fresk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: Fix rebuild of base when adding python packages
Date: Sun, 15 Nov 2026 15:58:03 +0000
Message-ID: <588647.patch.b650d2bf678b@nixpkgs.nixlore.dev>
In-Reply-To: <588647@nixpkgs.nixlore.dev>
References: <588647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588647/commits/b650d2bf678b8ef919f7393fde96a59953c03354
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
index 19b2c9601a7b..4fc224df47ae 100644
--- a/pkgs/by-name/ki/kicad/package.nix
+++ b/pkgs/by-name/ki/kicad/package.nix
@@ -29,6 +29,7 @@
   libngspice,
   withScripting ? true,
   python3,
+  extraPythonPackages ? ps: [ ],
   withJava ? false,
   jre,
   addons ? [ ],
@@ -48,6 +49,15 @@
 # };
 # ```
 
+# `extraPythonPackages`: Python packages for plugins, added to the wrapper's
+# PYTHONPATH. KiCad itself is not rebuilt.
+#
+# ```nix
+# kicad = pkgs.kicad.override {
+#   extraPythonPackages = ps: [ ps.numpy ];
+# };
+# ```
+
 # The `srcs` parameter can be used to override the kicad source code
 # and all libraries, which are otherwise inaccessible
 # to overlays since most of the kicad build expression has been
@@ -203,6 +213,7 @@ stdenv.mkDerivation rec {
       python.pkgs.six
       python.pkgs.requests
     ]
+    ++ optionals withScripting (extraPythonPackages python.pkgs)
     ++ addonsDrvs;
 
   nativeBuildInputs = [ makeWrapper ] ++ optionals withScripting [ python.pkgs.wrapPython ];
