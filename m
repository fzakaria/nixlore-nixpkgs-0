From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] haskellPackages: regenerate hackage-packages.nix
Date: Sun, 17 May 2026 14:03:30 +0000
Message-ID: <521260.patch.8125c8f95216@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/8125c8f95216442df01d7b10f16269db9aa2fb54
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/transitive-broken.yaml       | 6 +++++-
 pkgs/development/haskell-modules/hackage-packages.nix      | 7 +++++--
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index fa3b7d46559c..588fab88d77f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -192,6 +192,7 @@ dont-distribute-packages:
  - backblaze-b2-hs
  - backdropper
  - baikai
+ - baikai-agent
  - baikai-claude
  - baikai-effectful
  - baikai-kit
@@ -907,6 +908,9 @@ dont-distribute-packages:
  - eventium-memory
  - eventium-postgresql
  - eventium-sqlite
+ - eventlog-live
+ - eventlog-live-influxdb
+ - eventlog-live-otelcol
  - EventSocket
  - eventsource-geteventstore-store
  - eventsource-store-specs
@@ -3392,7 +3396,6 @@ dont-distribute-packages:
  - statistics-dirichlet
  - statsd-client
  - statsdi
- - steeloverseer
  - stern-brocot
  - STLinkUSB
  - stm-sbchan
@@ -3452,6 +3455,7 @@ dont-distribute-packages:
  - syb-with-class-instances-text
  - SybWidget
  - sydtest-amqp
+ - sydtest-mutation-plugin
  - sydtest-sqitch-postgres
  - sydtest-sqitch-postgres-persistent
  - sydtest-webdriver-screenshot
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 21224fa8d08a..38ed34d05dd5 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -98357,6 +98357,7 @@ self: {
       ];
       description = "Unattended coding-agent runs for the Baikai abstraction";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "baikai";
     }
   ) { };
@@ -227870,6 +227871,7 @@ self: {
       ];
       description = "Real-time monitoring for any Haskell application with little to no instrumentation";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "eventlog-live-otlp";
     }
   ) { };
@@ -227910,6 +227912,7 @@ self: {
       ];
       description = "Stream eventlog data into InfluxDB";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "eventlog-live-influxdb";
     }
   ) { };
@@ -227992,6 +227995,7 @@ self: {
       ];
       description = "Stream eventlog data to the OpenTelemetry Collector";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "eventlog-live-otelcol";
     }
   ) { };
@@ -474241,7 +474245,6 @@ self: {
       ];
       description = "A new, simple, composable concurrency abstraction";
       license = lib.meta.getLicenseFromSpdxId "MIT";
-      maintainers = [ lib.maintainers.turion ];
     }
   ) { };
 
@@ -663251,7 +663254,6 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "A file watcher and development tool";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "sos";
     }
   ) { };
@@ -683399,6 +683401,7 @@ self: {
       testToolDepends = [ sydtest-discover ];
       description = "GHC plugin that instruments code for sydtest's mutation testing";
       license = "unknown";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
