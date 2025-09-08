From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ocamlPackages.conan: init at 0.0.6
Date: Mon, 08 Sep 2025 06:21:47 +0000
Message-ID: <441127.patch.82a076931830@nixpkgs.nixlore.dev>
In-Reply-To: <441127@nixpkgs.nixlore.dev>
References: <441127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441127/commits/82a076931830d1e04a93e310a90b7d2892362c93
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/conan/default.nix           | 47 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/conan/default.nix

diff --git a/pkgs/development/ocaml-modules/conan/default.nix b/pkgs/development/ocaml-modules/conan/default.nix
new file mode 100644
index 000000000000..17f6b11b875a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/conan/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+  version ? "0.0.6",
+  ptime,
+  re,
+  uutf,
+  alcotest,
+  crowbar,
+  fmt,
+  rresult,
+}:
+
+buildDunePackage {
+  pname = "conan";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://github.com/mirage/conan/releases/download/v${version}/conan-${version}.tbz";
+    hash = "sha256-shAle4gXFf+53L+IZ4yFWewq7yZ5WlMEr9WotLvxHhY=";
+  };
+
+  propagatedBuildInputs = [
+    ptime
+    re
+    uutf
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    alcotest
+    crowbar
+    fmt
+    rresult
+  ];
+
+  minimalOCamlVersion = "4.12";
+
+  meta = {
+    description = "Identify type of your file (such as the MIME type)";
+    homepage = "https://github.com/mirage/conan";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 8b4a5428123e..fa10316c7067 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -270,6 +270,8 @@ let
 
         colors = callPackage ../development/ocaml-modules/colors { };
 
+        conan = callPackage ../development/ocaml-modules/conan { };
+
         conduit = callPackage ../development/ocaml-modules/conduit { };
 
         conduit-async = callPackage ../development/ocaml-modules/conduit/async.nix { };
