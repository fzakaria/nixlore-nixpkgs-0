From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] ocamlPackages.mirage-solo5: init at 0.10.0
Date: Fri, 04 Sep 2026 14:59:06 +0000
Message-ID: <559923.patch.83cdaa717fe7@nixpkgs.nixlore.dev>
In-Reply-To: <559923@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923/commits/83cdaa717fe7df2a5ffb7709ac5b7d401d2cda4f
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-solo5/default.nix    | 53 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mirage-solo5/default.nix

diff --git a/pkgs/development/ocaml-modules/mirage-solo5/default.nix b/pkgs/development/ocaml-modules/mirage-solo5/default.nix
new file mode 100644
index 000000000000..2e83c37bef52
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-solo5/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  bheap,
+  duration,
+  lwt,
+  metrics,
+  metrics-lwt,
+  mirage-runtime,
+  mirage-sleep,
+  ocaml-solo5,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "mirage-solo5";
+  version = "0.10.0";
+
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage-solo5/releases/download/v${finalAttrs.version}/mirage-solo5-${finalAttrs.version}.tbz";
+    hash = "sha256-iFzrIs5cfRF22r3tZpAnmr79LolCk4Pqxu5Xpz2XVIA=";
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
+    bheap
+    duration
+    lwt
+    metrics
+    metrics-lwt
+    mirage-runtime
+    mirage-sleep
+  ];
+
+  meta = {
+    description = "Solo5 core platform libraries for MirageOS";
+    homepage = "https://github.com/mirage/mirage-solo5";
+    changelog = "https://github.com/mirage/mirage-solo5/blob/v${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.stepbrobd ];
+    inherit (ocaml-solo5.meta) platforms;
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index e6d36fdf17a7..bcd4a077ffd8 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1374,6 +1374,8 @@ let
 
         mirage-sleep = callPackage ../development/ocaml-modules/mirage-sleep { };
 
+        mirage-solo5 = callPackage ../development/ocaml-modules/mirage-solo5 { };
+
         mirage-time = callPackage ../development/ocaml-modules/mirage-time { };
 
         mirage-time-unix = callPackage ../development/ocaml-modules/mirage-time/unix.nix { };
