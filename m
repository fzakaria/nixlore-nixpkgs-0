From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.nunchaku: init at 0.6-unstable-2025-12-07
Date: Sat, 25 Jul 2026 12:54:03 +0000
Message-ID: <545598.patch.9dfc61efa66a@nixpkgs.nixlore.dev>
In-Reply-To: <545598@nixpkgs.nixlore.dev>
References: <545598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545598/commits/9dfc61efa66a35bfb86d44315c8b804fe74f7f69
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/nunchaku/default.nix        | 40 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/nunchaku/default.nix

diff --git a/pkgs/development/ocaml-modules/nunchaku/default.nix b/pkgs/development/ocaml-modules/nunchaku/default.nix
new file mode 100644
index 000000000000..792de10cb7e3
--- /dev/null
+++ b/pkgs/development/ocaml-modules/nunchaku/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  menhir,
+  containers,
+  containers-data,
+  iter,
+  num,
+}:
+buildDunePackage {
+  pname = "nunchaku";
+  version = "0.6-unstable-2026-07-11";
+
+  minimalOCamlVersion = "4.14";
+
+  src = fetchFromGitHub {
+    owner = "nunchaku-inria";
+    repo = "nunchaku";
+    rev = "d23a876d788e9d7fb59ec58a003cf1d0765723f1";
+    hash = "sha256-7qpT/m22Z1LycQKXv08JYKpfafUX1eo/tDyek14AkFo=";
+  };
+
+  nativeBuildInputs = [ menhir ];
+  buildInputs = [
+    containers
+    containers-data
+    iter
+    num
+  ];
+
+  meta = {
+    description = "A counter-example finder for higher-order logic";
+    homepage = "https://nunchaku-inria.github.io/nunchaku/";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sempiternal-aurora ];
+    mainProgram = "nunchaku";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index cb806ebf90d3..2cc6c905f2c6 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1486,6 +1486,8 @@ let
           else
             null;
 
+        nunchaku = callPackage ../development/ocaml-modules/nunchaku { };
+
         ### O ###
 
         ocaml_cairo = callPackage ../development/ocaml-modules/ocaml-cairo { };
