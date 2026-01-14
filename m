From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnschef: migrate to by-name and update Python packaging
Date: Wed, 14 Jan 2026 21:29:59 +0000
Message-ID: <480168.patch.a9651b190bfb@nixpkgs.nixlore.dev>
In-Reply-To: <480168@nixpkgs.nixlore.dev>
References: <480168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480168/commits/a9651b190bfb58a67e17cdae486508d8e06f018f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move dnschef to pkgs/by-name and modernize its Python setup:
- switch to python3Packages.buildPythonApplication
- use explicit python3Packages.* deps
- replace sha256 with hash
- remove manual wiring from all-packages.nix

Brings dnschef in line with current by-name and Python packaging conventions.
---
 pkgs/by-name/dn/dnschef/package.nix       | 32 ++++++++++++++++++++++
 pkgs/tools/networking/dnschef/default.nix | 33 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 32 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/dn/dnschef/package.nix
 delete mode 100644 pkgs/tools/networking/dnschef/default.nix

diff --git a/pkgs/by-name/dn/dnschef/package.nix b/pkgs/by-name/dn/dnschef/package.nix
new file mode 100644
index 000000000000..918b1afc6dcb
--- /dev/null
+++ b/pkgs/by-name/dn/dnschef/package.nix
@@ -0,0 +1,32 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  lib,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "dnschef";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "iphelix";
+    repo = "dnschef";
+    rev = "a395411ae1f5c262d0b80d06a45a445f696f3243";
+    hash = "sha256-OMy89YAtAHplLm/51kzXIlz2BiGJjSsY9h/+wg2Hg1I=";
+  };
+
+  pyproject = false;
+  installPhase = ''
+    install -D ./dnschef.py $out/bin/dnschef
+  '';
+
+  dependencies = [ python3Packages.dnslib ];
+
+  meta = {
+    homepage = "https://github.com/iphelix/dnschef";
+    description = "Highly configurable DNS proxy for penetration testers and malware analysts";
+    mainProgram = "dnschef";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.gfrascadorio ];
+  };
+}
diff --git a/pkgs/tools/networking/dnschef/default.nix b/pkgs/tools/networking/dnschef/default.nix
deleted file mode 100644
index acee093c2758..000000000000
--- a/pkgs/tools/networking/dnschef/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  buildPythonApplication,
-  fetchFromGitHub,
-  dnslib,
-  lib,
-}:
-
-buildPythonApplication {
-  pname = "dnschef";
-  version = "0.4";
-
-  src = fetchFromGitHub {
-    owner = "iphelix";
-    repo = "dnschef";
-    rev = "a395411ae1f5c262d0b80d06a45a445f696f3243";
-    sha256 = "0ll3hw6w5zhzyqc2p3c9443gcp12sx6ddybg5rjpl01dh3svrk1q";
-  };
-
-  pyproject = false;
-  installPhase = ''
-    install -D ./dnschef.py $out/bin/dnschef
-  '';
-
-  propagatedBuildInputs = [ dnslib ];
-
-  meta = {
-    homepage = "https://github.com/iphelix/dnschef";
-    description = "Highly configurable DNS proxy for penetration testers and malware analysts";
-    mainProgram = "dnschef";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.gfrascadorio ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09ffb58d50f9..9a118b5a2a73 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1826,8 +1826,6 @@ with pkgs;
     gst-plugins-good = gst_all_1.gst-plugins-good.override { gtkSupport = true; };
   };
 
-  dnschef = python3Packages.callPackage ../tools/networking/dnschef { };
-
   inherit (ocamlPackages) dot-merlin-reader;
 
   inherit (ocamlPackages) dune-release;
