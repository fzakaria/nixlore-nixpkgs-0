From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] ocamlPackages.charrua: init at 3.2.1
Date: Fri, 04 Sep 2026 14:59:01 +0000
Message-ID: <559923.patch.2306b52d8bb2@nixpkgs.nixlore.dev>
In-Reply-To: <559923@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923/commits/2306b52d8bb231aa6f2e2dcc29cf6100412182f5
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/charrua/default.nix         | 42 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/charrua/default.nix

diff --git a/pkgs/development/ocaml-modules/charrua/default.nix b/pkgs/development/ocaml-modules/charrua/default.nix
new file mode 100644
index 000000000000..7ada84a15bba
--- /dev/null
+++ b/pkgs/development/ocaml-modules/charrua/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  cstruct,
+  fmt,
+  ipaddr,
+  macaddr,
+  ohex,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "charrua";
+  version = "3.2.1";
+
+  __structuredAttrs = true;
+
+  minimalOCamlVersion = "4.13";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/charrua/releases/download/v${finalAttrs.version}/charrua-${finalAttrs.version}.tbz";
+    hash = "sha256-I/66d92SSIPTNgWiS0Quvmzoc+ZzvGNMLHuLgoQ8PgU=";
+  };
+
+  propagatedBuildInputs = [
+    cstruct
+    fmt
+    ipaddr
+    macaddr
+    ohex
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "DHCP wire frame encoder and decoder";
+    homepage = "https://github.com/mirage/charrua";
+    changelog = "https://github.com/mirage/charrua/blob/v${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.stepbrobd ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f8e7f16a1d61..d5836343cc7c 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -265,6 +265,8 @@ let
 
         charon = callPackage ../development/ocaml-modules/charon { };
 
+        charrua = callPackage ../development/ocaml-modules/charrua { };
+
         chrome-trace = callPackage ../development/ocaml-modules/chrome-trace { };
 
         cil = callPackage ../development/ocaml-modules/cil { };
