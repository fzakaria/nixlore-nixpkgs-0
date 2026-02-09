From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/25] clightd: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 01:50:53 +0000
Message-ID: <488549.patch.a5b595c85903@nixpkgs.nixlore.dev>
In-Reply-To: <488549@nixpkgs.nixlore.dev>
References: <488549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488549/commits/a5b595c85903d80b878dab1b3303911061185252
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clightd/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/clightd/package.nix b/pkgs/by-name/cl/clightd/package.nix
index c5f7223b9a32..93bef232b79e 100644
--- a/pkgs/by-name/cl/clightd/package.nix
+++ b/pkgs/by-name/cl/clightd/package.nix
@@ -39,10 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-LOhBBd7QL5kH4TzMFgrh70C37WsFdsiKArP+tIEiPWo=";
   };
 
-  # dbus-1.pc has datadir=/etc
-  SYSTEM_BUS_DIR = "${placeholder "out"}/share/dbus-1/system-services";
-  # polkit-gobject-1.pc has prefix=${polkit.out}
-  POLKIT_ACTION_DIR = "${placeholder "out"}/share/polkit-1/actions";
+  env = {
+    # dbus-1.pc has datadir=/etc
+    SYSTEM_BUS_DIR = "${placeholder "out"}/share/dbus-1/system-services";
+    # polkit-gobject-1.pc has prefix=${polkit.out}
+    POLKIT_ACTION_DIR = "${placeholder "out"}/share/polkit-1/actions";
+  };
 
   postPatch = ''
     sed -i "s@pkg_get_variable(SYSTEM_BUS_DIR.*@set(SYSTEM_BUS_DIR $SYSTEM_BUS_DIR)@" CMakeLists.txt
