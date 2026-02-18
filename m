From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/68] prometheus-postfix-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:28 +0000
Message-ID: <491874.patch.5415efc77ee3@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/5415efc77ee388ce1dcdeafce3971636e9ca85fb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-postfix-exporter/package.nix   | 49 +++++++++++++++++++
 .../prometheus/postfix-exporter.nix           | 49 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 49 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-postfix-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/postfix-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-postfix-exporter/package.nix b/pkgs/by-name/pr/prometheus-postfix-exporter/package.nix
new file mode 100644
index 000000000000..1ed957e1bd3f
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-postfix-exporter/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  nixosTests,
+  systemdLibs,
+  withSystemdSupport ? true,
+}:
+
+buildGoModule rec {
+  pname = "postfix_exporter";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "Hsn723";
+    repo = "postfix_exporter";
+    tag = "v${version}";
+    sha256 = "sha256-xpzYhdmryUV3RKGgvqJkTpi3mv/0LMHoMiAZX+i0BmI=";
+  };
+
+  vendorHash = "sha256-3jZWyaLoSAqjutmKp1RowvLuFVNnp+Vz+v8jL7fvzbo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeBuildInputs = lib.optionals withSystemdSupport [ makeWrapper ];
+  buildInputs = lib.optionals withSystemdSupport [ systemdLibs ];
+  tags = lib.optionals (!withSystemdSupport) "nosystemd";
+
+  postInstall = lib.optionals withSystemdSupport ''
+    wrapProgram $out/bin/postfix_exporter \
+      --prefix LD_LIBRARY_PATH : "${lib.getLib systemdLibs}/lib"
+  '';
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) postfix; };
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Prometheus exporter for Postfix";
+    mainProgram = "postfix_exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      globin
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/postfix-exporter.nix b/pkgs/servers/monitoring/prometheus/postfix-exporter.nix
deleted file mode 100644
index 1ed957e1bd3f..000000000000
--- a/pkgs/servers/monitoring/prometheus/postfix-exporter.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  makeWrapper,
-  nixosTests,
-  systemdLibs,
-  withSystemdSupport ? true,
-}:
-
-buildGoModule rec {
-  pname = "postfix_exporter";
-  version = "0.18.0";
-
-  src = fetchFromGitHub {
-    owner = "Hsn723";
-    repo = "postfix_exporter";
-    tag = "v${version}";
-    sha256 = "sha256-xpzYhdmryUV3RKGgvqJkTpi3mv/0LMHoMiAZX+i0BmI=";
-  };
-
-  vendorHash = "sha256-3jZWyaLoSAqjutmKp1RowvLuFVNnp+Vz+v8jL7fvzbo=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  nativeBuildInputs = lib.optionals withSystemdSupport [ makeWrapper ];
-  buildInputs = lib.optionals withSystemdSupport [ systemdLibs ];
-  tags = lib.optionals (!withSystemdSupport) "nosystemd";
-
-  postInstall = lib.optionals withSystemdSupport ''
-    wrapProgram $out/bin/postfix_exporter \
-      --prefix LD_LIBRARY_PATH : "${lib.getLib systemdLibs}/lib"
-  '';
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) postfix; };
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Prometheus exporter for Postfix";
-    mainProgram = "postfix_exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      globin
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9aa549c5ab93..342e5f74e167 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-postfix-exporter = callPackage ../servers/monitoring/prometheus/postfix-exporter.nix { };
   prometheus-postgres-exporter =
     callPackage ../servers/monitoring/prometheus/postgres-exporter.nix
       { };
