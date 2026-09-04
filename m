From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] ocamlPackages.mirage-net-solo5: init at 0.8.1
Date: Fri, 04 Sep 2026 14:59:07 +0000
Message-ID: <559923.patch.fb54b3a673ab@nixpkgs.nixlore.dev>
In-Reply-To: <559923@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923/commits/fb54b3a673ab0619a1350789ecfc3cd4dbdaafb9
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mirage-net-solo5/default.nix              | 55 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mirage-net-solo5/default.nix

diff --git a/pkgs/development/ocaml-modules/mirage-net-solo5/default.nix b/pkgs/development/ocaml-modules/mirage-net-solo5/default.nix
new file mode 100644
index 000000000000..e6c6e2b1d5f2
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-net-solo5/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  cstruct,
+  fmt,
+  logs,
+  lwt,
+  macaddr,
+  metrics,
+  mirage-net,
+  mirage-solo5,
+  ocaml-solo5,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "mirage-net-solo5";
+  version = "0.8.1";
+
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage-net-solo5/releases/download/v${finalAttrs.version}/mirage-net-solo5-${finalAttrs.version}.tbz";
+    hash = "sha256-dcjX56KZz4pxbPDpFlm40vkrdW0pwVW4y+9Ihiikx3o=";
+  };
+
+  nativeBuildInputs = [ ocaml-solo5 ];
+
+  preBuild = ''
+    cat > dune-workspace <<EOF
+    (lang dune 3.0)
+    (context (default (name solo5) (toolchain solo5)))
+    EOF
+  '';
+
+  propagatedBuildInputs = [
+    cstruct
+    fmt
+    logs
+    lwt
+    macaddr
+    metrics
+    mirage-net
+    mirage-solo5
+  ];
+
+  meta = {
+    description = "Solo5 implementation of MirageOS network interface";
+    homepage = "https://github.com/mirage/mirage-net-solo5";
+    changelog = "https://github.com/mirage/mirage-net-solo5/blob/v${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.stepbrobd ];
+    inherit (ocaml-solo5.meta) platforms;
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index bcd4a077ffd8..a9d70e5d6312 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1358,6 +1358,8 @@ let
 
         mirage-net = callPackage ../development/ocaml-modules/mirage-net { };
 
+        mirage-net-solo5 = callPackage ../development/ocaml-modules/mirage-net-solo5 { };
+
         mirage-net-xen = callPackage ../development/ocaml-modules/mirage-net-xen { };
 
         mirage-profile = callPackage ../development/ocaml-modules/mirage-profile { };
