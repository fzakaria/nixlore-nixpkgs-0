From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] ocamlPackages.utcp: init at 0.0.9
Date: Fri, 04 Sep 2026 14:59:04 +0000
Message-ID: <559923.patch.7749925b8c16@nixpkgs.nixlore.dev>
In-Reply-To: <559923@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923/commits/7749925b8c165080fe454b439101aa69af8b7841
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/utcp/default.nix            | 70 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/utcp/default.nix

diff --git a/pkgs/development/ocaml-modules/utcp/default.nix b/pkgs/development/ocaml-modules/utcp/default.nix
new file mode 100644
index 000000000000..40d2b7580f0f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/utcp/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  alcotest,
+  base64,
+  crowbar,
+  cstruct,
+  duration,
+  fmt,
+  ipaddr,
+  ipaddr-cstruct,
+  logs,
+  lwt,
+  metrics,
+  mirage-crypto-rng,
+  mirage-mtime,
+  mirage-sleep,
+  mtime,
+  ohex,
+  randomconv,
+  tcpip,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "utcp";
+  version = "0.0.9";
+
+  __structuredAttrs = true;
+
+  minimalOCamlVersion = "4.13";
+
+  src = fetchurl {
+    url = "https://git.robur.coop/robur/utcp/releases/download/v${finalAttrs.version}/utcp-${finalAttrs.version}.tbz";
+    hash = "sha256-uJ5Aedu4Bm+mL35Ao7n3NCelb2/IIczkVKyE1yfTcQc=";
+  };
+
+  propagatedBuildInputs = [
+    base64
+    cstruct
+    duration
+    fmt
+    ipaddr
+    ipaddr-cstruct
+    logs
+    lwt
+    metrics
+    mirage-crypto-rng
+    mirage-mtime
+    mirage-sleep
+    mtime
+    randomconv
+    tcpip
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    alcotest
+    crowbar
+    ohex
+  ];
+
+  meta = {
+    description = "Implementation of the Transmission Control Protocol in OCaml";
+    homepage = "https://github.com/robur-coop/utcp";
+    changelog = "https://github.com/robur-coop/utcp/blob/v${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.stepbrobd ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 89a59bb53bcf..e6d36fdf17a7 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2251,6 +2251,8 @@ let
 
         uring = callPackage ../development/ocaml-modules/uring { };
 
+        utcp = callPackage ../development/ocaml-modules/utcp { };
+
         utop = callPackage ../development/tools/ocaml/utop { };
 
         uucd = callPackage ../development/ocaml-modules/uucd { };
