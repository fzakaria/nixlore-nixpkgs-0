From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] nginxModules.otel: move to nginx*DynamicModules
Date: Mon, 19 Oct 2026 16:44:44 +0000
Message-ID: <576042.patch.dd5ba8173785@nixpkgs.nixlore.dev>
In-Reply-To: <576042@nixpkgs.nixlore.dev>
References: <576042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576042/commits/dd5ba81737854d1d002957dcfe166342b649e450
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such that it can be built independent of nginx.
---
 nixos/tests/nginx/otel.nix                    |  5 +-
 .../nginx/dynamic-modules/otel/package.nix    | 72 +++++++++++++++++++
 pkgs/servers/http/nginx/module-aliases.nix    |  1 +
 .../http/nginx/modules/otel/package.nix       | 71 ------------------
 4 files changed, 74 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/servers/http/nginx/dynamic-modules/otel/package.nix
 delete mode 100644 pkgs/servers/http/nginx/modules/otel/package.nix

diff --git a/nixos/tests/nginx/otel.nix b/nixos/tests/nginx/otel.nix
index 2d758ef408f2..e4f2614b2bb6 100644
--- a/nixos/tests/nginx/otel.nix
+++ b/nixos/tests/nginx/otel.nix
@@ -23,7 +23,7 @@
       services.nginx = {
         enable = true;
         package = mkPackage pkgs;
-        additionalModules = [ pkgs.nginxModules.otel ];
+        dynamicModules = ms: [ ms.otel ];
         commonHttpConfig = ''
           otel_exporter {
             endpoint localhost:4317;
@@ -50,9 +50,6 @@
       machine.wait_for_unit("nginx")
       machine.wait_for_open_port(80)
 
-      machine.succeed("test -e ${cfg.package}/modules/ngx_otel_module.so")
-      machine.succeed("grep -F ngx_otel_module.so ${cfg.package}/etc/nginx/dynamic-modules.conf")
-
       response = machine.wait_until_succeeds("curl -fsS http://127.0.0.1/")
       t.assertIn("otel-ok", response)
 
diff --git a/pkgs/servers/http/nginx/dynamic-modules/otel/package.nix b/pkgs/servers/http/nginx/dynamic-modules/otel/package.nix
new file mode 100644
index 000000000000..f82ae8f4867a
--- /dev/null
+++ b/pkgs/servers/http/nginx/dynamic-modules/otel/package.nix
@@ -0,0 +1,72 @@
+{
+  abseil-cpp,
+  c-ares,
+  cmake,
+  fetchFromGitHub,
+  grpc,
+  lib,
+  nixosTests,
+  nlohmann_json,
+  openssl,
+  opentelemetry-cpp,
+  pkg-config,
+  protobuf,
+  re2,
+  zlib,
+  stdenv,
+  nginx,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "otel";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "nginxinc";
+    repo = "nginx-otel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pGe+1nPH8zUQhcyVxH5/nxwNFMsoOYCUecuDVs1rS4o=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    protobuf
+    grpc
+  ];
+
+  buildInputs = [
+    grpc
+    protobuf
+    opentelemetry-cpp
+    c-ares
+    re2
+    abseil-cpp
+    nlohmann_json
+    openssl
+    zlib
+    nginx
+  ] ++ nginx.buildInputs;
+
+  strictDeps = true;
+
+  cmakeFlags = [
+    "-DNGX_OTEL_GRPC=package"
+    "-DNGX_OTEL_SDK=package"
+    "-DNGX_OTEL_PROTO_DIR=${opentelemetry-cpp.opentelemetry-proto}"
+    "-DCMAKE_LIBRARY_OUTPUT_DIRECTORY=${placeholder "out"}/modules"
+  ];
+
+  dontInstall = true;
+
+  passthru = {
+    tests = { inherit (nixosTests.nginx.stable) otel; };
+  };
+
+  meta = {
+    description = "OpenTelemetry support for nginx";
+    homepage = "https://github.com/nginxinc/nginx-otel";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/servers/http/nginx/module-aliases.nix b/pkgs/servers/http/nginx/module-aliases.nix
index e0c2018765b3..be977d0bfa93 100644
--- a/pkgs/servers/http/nginx/module-aliases.nix
+++ b/pkgs/servers/http/nginx/module-aliases.nix
@@ -12,6 +12,7 @@ self: {
   naxsi = throw "naxsi was removed because the build was broken & the repo is archived"; # Added 2026-08-02
   ngx_aws_auth = throw "ngx_aws_auth was renamed to aws-auth";
   opentracing = throw "opentracing-cpp was removed because opentracing as been archived upstream"; # Added 2025-10-19
+  otel = throw "otel was removed from nginxModules because it's a dynamic module now. Use services.nginx.dynamicModules to install it."; # Added 2026-10-19
   pagespeed = throw "pagespeed was removed because the upstream repo is archived & the build was broken"; # Added 2026-08-02
   statsd = throw "statsd was removed because its upstream source vanished"; # Added 2026-07-28
   # keep-sorted end
diff --git a/pkgs/servers/http/nginx/modules/otel/package.nix b/pkgs/servers/http/nginx/modules/otel/package.nix
deleted file mode 100644
index b57658456203..000000000000
--- a/pkgs/servers/http/nginx/modules/otel/package.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  abseil-cpp,
-  c-ares,
-  cmake,
-  fetchFromGitHub,
-  grpc,
-  lib,
-  mkNginxPlugin,
-  nixosTests,
-  nlohmann_json,
-  openssl,
-  opentelemetry-cpp,
-  pkg-config,
-  protobuf,
-  re2,
-  zlib,
-}:
-
-mkNginxPlugin (finalAttrs: {
-  pname = "otel";
-  version = "0.1.2";
-
-  src = fetchFromGitHub {
-    owner = "nginxinc";
-    repo = "nginx-otel";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-pGe+1nPH8zUQhcyVxH5/nxwNFMsoOYCUecuDVs1rS4o=";
-  };
-
-  # nginx-otel can only be loaded dynamically.
-  dynamic = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    protobuf
-    grpc
-  ];
-
-  buildInputs = [
-    grpc
-    protobuf
-    opentelemetry-cpp
-    c-ares
-    re2
-    abseil-cpp
-    nlohmann_json
-    openssl
-    zlib
-  ];
-
-  # Read by the module's config script. nginx's install step does not know
-  # about the cmake-built .so, so cmake writes it into the modules dir itself.
-  preConfigure = ''
-    export NGX_OTEL_CMAKE_OPTS="-DNGX_OTEL_GRPC=package -DNGX_OTEL_SDK=package -DNGX_OTEL_PROTO_DIR=${opentelemetry-cpp.opentelemetry-proto} -DCMAKE_LIBRARY_OUTPUT_DIRECTORY=$out/modules"
-  '';
-
-  passthru = {
-    # cmake's setup hook would replace nginx's configurePhase.
-    forNginx.dontUseCmakeConfigure = true;
-
-    tests = { inherit (nixosTests.nginx.stable) otel; };
-  };
-
-  meta = {
-    description = "OpenTelemetry support for nginx";
-    homepage = "https://github.com/nginxinc/nginx-otel";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ kranzes ];
-  };
-})
