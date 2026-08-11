From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.luv-0-5-12: drop
Date: Tue, 11 Aug 2026 12:02:19 +0000
Message-ID: <551463.patch.93eece00c4b9@nixpkgs.nixlore.dev>
In-Reply-To: <551463@nixpkgs.nixlore.dev>
References: <551463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551463/commits/93eece00c4b966fadec935498ae68e940e3caae2
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/luv/default.nix | 88 ++++++++-----------
 pkgs/top-level/ocaml-packages.nix             | 12 +--
 2 files changed, 44 insertions(+), 56 deletions(-)

diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
index 3360f9077a1c..34928ba39182 100644
--- a/pkgs/development/ocaml-modules/luv/default.nix
+++ b/pkgs/development/ocaml-modules/luv/default.nix
@@ -8,59 +8,47 @@
   file,
 }:
 
-let
-  generic =
-    {
-      version,
-      sha256,
-    }:
-    buildDunePackage (finalAttrs: {
-      pname = "luv";
-      inherit version;
+buildDunePackage (finalAttrs: {
+  pname = "luv";
+  version = "0.5.14";
 
-      src = fetchurl {
-        url = "https://github.com/aantron/luv/releases/download/${finalAttrs.version}/luv-${finalAttrs.version}.tar.gz";
-        inherit sha256;
-      };
+  src = fetchurl {
+    url = "https://github.com/aantron/luv/releases/download/${finalAttrs.version}/luv-${finalAttrs.version}.tar.gz";
+    hash =
+      {
+        "0.5.14" = "sha256-jgG0pQyIds3ZjY4kXAaHxNxNiDrtFhrZxazh+x/arpk=";
+        "0.5.12" = "sha256-dp9qCIYqSdROIAQ+Jw73F3vMe7hnkDe8BgZWImNMVsA=";
+      }
+      ."${finalAttrs.version}";
+  };
 
-      patches = lib.optional (lib.versionOlder version "0.5.14") ./incompatible-pointer-type-fix.diff;
+  patches = lib.optional (lib.versionOlder finalAttrs.version "0.5.14") ./incompatible-pointer-type-fix.diff;
 
-      postConfigure = ''
-        substituteInPlace "src/c/vendor/configure/ltmain.sh" --replace-fail /usr/bin/file file
-      '';
+  postConfigure = ''
+    substituteInPlace "src/c/vendor/configure/ltmain.sh" --replace-fail /usr/bin/file file
+  '';
 
-      nativeBuildInputs = [ file ];
-      propagatedBuildInputs = [
-        ctypes
-        result
-      ];
-      checkInputs = [ alcotest ];
-      doCheck = true;
+  nativeBuildInputs = [ file ];
+  propagatedBuildInputs = [
+    ctypes
+    result
+  ];
+  checkInputs = [ alcotest ];
+  doCheck = true;
 
-      meta = {
-        homepage = "https://github.com/aantron/luv";
-        description = "Binding to libuv: cross-platform asynchronous I/O";
-        # MIT-licensed, extra licenses apply partially to libuv vendor
-        license = with lib.licenses; [
-          mit
-          bsd2
-          bsd3
-          cc-by-sa-40
-        ];
-        maintainers = with lib.maintainers; [
-          locallycompact
-          sternenseemann
-        ];
-      };
-    });
-in
-{
-  luv-0-5-12 = generic {
-    version = "0.5.12";
-    sha256 = "sha256-dp9qCIYqSdROIAQ+Jw73F3vMe7hnkDe8BgZWImNMVsA=";
-  };
-  luv = generic {
-    version = "0.5.14";
-    sha256 = "sha256-jgG0pQyIds3ZjY4kXAaHxNxNiDrtFhrZxazh+x/arpk=";
+  meta = {
+    homepage = "https://github.com/aantron/luv";
+    description = "Binding to libuv: cross-platform asynchronous I/O";
+    # MIT-licensed, extra licenses apply partially to libuv vendor
+    license = with lib.licenses; [
+      mit
+      bsd2
+      bsd3
+      cc-by-sa-40
+    ];
+    maintainers = with lib.maintainers; [
+      locallycompact
+      sternenseemann
+    ];
   };
-}
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 90099320e7ae..0709daa1beba 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1175,12 +1175,7 @@ let
 
         lutils = callPackage ../development/ocaml-modules/lutils { };
 
-        inherit
-          (callPackage ../development/ocaml-modules/luv {
-          })
-          luv-0-5-12
-          luv
-          ;
+        luv = callPackage ../development/ocaml-modules/luv { };
 
         lwd = callPackage ../development/ocaml-modules/lwd { };
 
@@ -2375,6 +2370,11 @@ let
         gd4o = throw "ocamlPackages.gd4o is not maintained, use ocamlPackages.gd instead";
         hol_light = pkgs.hol_light; # Added 2026-06-02
         lablgtk-extras = throw "lablgtk-extras has been removed as it depends on sourceview2, which has been removed from nixpkgs"; # Added 2026-08-11
+        luv-0-5-12 = luv.overrideAttrs (_: {
+          # Added 2026-08-11
+          version = "0.5.12";
+          __intentionallyOverridingVersion = true;
+        });
         mirage-bootvar-unix = throw "ocamlPackages.mirage-bootvar-unix has been removed, superseded by ocamlPackages.mirage-bootvar"; # Added 2026-08-18
         mirage-bootvar-xen = throw "ocamlPackages.mirage-bootvar-xen has been removed, superseded by ocamlPackages.mirage-bootvar"; # Added 2026-08-18
         notty = throw "2026-05-05: notty is no longer maintained, use notty-community instead";
