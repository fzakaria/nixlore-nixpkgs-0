From: "etwas" <ein@etwas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graylog-7_0: Init at 7.0.0
Date: Thu, 13 Nov 2025 12:45:40 +0000
Message-ID: <461231.patch.fb465265edb4@nixpkgs.nixlore.dev>
In-Reply-To: <461231@nixpkgs.nixlore.dev>
References: <461231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461231/commits/fb465265edb46be2978ee3f688eda071ec989f35
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/graylog/7.0.nix     | 10 ++++++++++
 pkgs/tools/misc/graylog/graylog.nix | 10 +++++++++-
 pkgs/top-level/all-packages.nix     |  2 ++
 3 files changed, 21 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/misc/graylog/7.0.nix

diff --git a/pkgs/tools/misc/graylog/7.0.nix b/pkgs/tools/misc/graylog/7.0.nix
new file mode 100644
index 000000000000..91eccb7a1612
--- /dev/null
+++ b/pkgs/tools/misc/graylog/7.0.nix
@@ -0,0 +1,10 @@
+{ callPackage, lib, ... }:
+let
+  buildGraylog = callPackage ./graylog.nix { };
+in
+buildGraylog {
+  version = "7.0.0";
+  hash = "sha256-M8FM3qErHhW7ydp62ncQQ8SpaPynpG24/k2auAWeS28=";
+  maintainers = with lib.maintainers; [ etwas ];
+  license = lib.licenses.sspl;
+}
diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
index 3890f493f295..d1b0955121b3 100644
--- a/pkgs/tools/misc/graylog/graylog.nix
+++ b/pkgs/tools/misc/graylog/graylog.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   openjdk11_headless,
   openjdk17_headless,
+  openjdk21_headless,
   systemd,
   nixosTests,
 }:
@@ -30,7 +31,14 @@ stdenv.mkDerivation rec {
   makeWrapperArgs = [
     "--set-default"
     "JAVA_HOME"
-    "${if (lib.versionAtLeast version "5.0") then openjdk17_headless else openjdk11_headless}"
+    "${
+      if (lib.versionAtLeast version "7.0") then
+        openjdk21_headless
+      else if (lib.versionAtLeast version "5.0") then
+        openjdk17_headless
+      else
+        openjdk11_headless
+    }"
     "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ systemd ]}"
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4aedb08df141..69448119d6d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2872,8 +2872,10 @@ with pkgs;
   inherit
     ({
       graylog-6_1 = callPackage ../tools/misc/graylog/6.1.nix { };
+      graylog-7_0 = callPackage ../tools/misc/graylog/7.0.nix { };
     })
     graylog-6_1
+    graylog-7_0
     ;
 
   graylogPlugins = recurseIntoAttrs (
