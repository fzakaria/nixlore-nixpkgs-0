From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackages.ppx_windtrap: init at 0.1.0 (inherited from windtrap)
Date: Wed, 04 Nov 2026 17:07:01 +0000
Message-ID: <583240.patch.fc119d6a2669@nixpkgs.nixlore.dev>
In-Reply-To: <583240@nixpkgs.nixlore.dev>
References: <583240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583240/commits/fc119d6a2669b8b9c7ae138db1b43de300dfff29
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pulse Alpha
---
 .../ocaml-modules/windtrap/ppx.nix            | 28 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/windtrap/ppx.nix

diff --git a/pkgs/development/ocaml-modules/windtrap/ppx.nix b/pkgs/development/ocaml-modules/windtrap/ppx.nix
new file mode 100644
index 000000000000..667eddf4c82c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/windtrap/ppx.nix
@@ -0,0 +1,28 @@
+{
+  buildDunePackage,
+  windtrap,
+  ppxlib,
+}:
+
+buildDunePackage {
+  pname = "ppx_windtrap";
+  inherit (windtrap) version src;
+
+  minimalOCamlVersion = "5.3";
+
+  propagatedBuildInputs = [
+    windtrap
+    ppxlib
+  ];
+
+  doCheck = true;
+
+  # skip “collapse_home” tests, because $HOME ≠ getpwuid in the sandbox
+  preCheck = ''
+    unset HOME
+  '';
+
+  meta = windtrap.meta // {
+    description = "PPX and instrumentation backend for windtrap";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index a9d70e5d6312..cb4d84d99126 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1876,6 +1876,8 @@ let
 
         ppx_tools_versioned = callPackage ../development/ocaml-modules/ppx_tools_versioned { };
 
+        ppx_windtrap = callPackage ../development/ocaml-modules/windtrap/ppx.nix { };
+
         ppx_yojson_conv = callPackage ../development/ocaml-modules/ppx_yojson_conv { };
 
         ppx_yojson_conv_lib = callPackage ../development/ocaml-modules/ppx_yojson_conv_lib { };
