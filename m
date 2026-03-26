From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] findent: init at 4.3.6
Date: Thu, 26 Mar 2026 08:40:59 +0000
Message-ID: <503674.patch.5557590cc551@nixpkgs.nixlore.dev>
In-Reply-To: <503674@nixpkgs.nixlore.dev>
References: <503674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503674/commits/5557590cc55190060f13cf5f7b6416dbdef6fad6
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/findent/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/fi/findent/package.nix

diff --git a/pkgs/by-name/fi/findent/package.nix b/pkgs/by-name/fi/findent/package.nix
new file mode 100644
index 000000000000..8ff3fe7ddf22
--- /dev/null
+++ b/pkgs/by-name/fi/findent/package.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "findent";
+  version = "4.3.6";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/findent/findent-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ctg02P8P3R27lCpv3tILSZ5ikn2Va25jHOWIuRfIONQ=";
+  };
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  checkTargets = [ "installcheck" ];
+
+  meta = {
+    description = "Fortran source code formatter";
+    homepage = "https://sourceforge.net/findent/";
+    license = lib.licenses.bsd3;
+    mainProgram = "findent";
+    maintainers = with lib.maintainers; [ sheepforce ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
