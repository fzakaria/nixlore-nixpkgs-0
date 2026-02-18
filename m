From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/68] prometheus-idrac-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:03 +0000
Message-ID: <491874.patch.3932edb6924a@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/3932edb6924a22d93bebc3fe6c982993af3f7ca9
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../config-from-environment.patch             | 100 ++++++++++++++++++
 .../pr/prometheus-idrac-exporter/package.nix  |  39 +++++++
 .../monitoring/prometheus/idrac-exporter.nix  |  39 -------
 .../config-from-environment.patch             | 100 ------------------
 pkgs/top-level/all-packages.nix               |   1 -
 5 files changed, 139 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-idrac-exporter/config-from-environment.patch
 create mode 100644 pkgs/by-name/pr/prometheus-idrac-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/idrac-exporter.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/idrac-exporter/config-from-environment.patch

diff --git a/pkgs/by-name/pr/prometheus-idrac-exporter/config-from-environment.patch b/pkgs/by-name/pr/prometheus-idrac-exporter/config-from-environment.patch
new file mode 100644
index 000000000000..e3aa42480242
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-idrac-exporter/config-from-environment.patch
@@ -0,0 +1,100 @@
+diff --git a/internal/config/config.go b/internal/config/config.go
+index ba8f066..1c801cd 100644
+--- a/internal/config/config.go
++++ b/internal/config/config.go
+@@ -2,8 +2,11 @@ package config
+ 
+ import (
+ 	"encoding/base64"
++	"fmt"
+ 	"os"
++	"strconv"
+ 	"sync"
++
+ 	"github.com/mrlhansen/idrac_exporter/internal/logging"
+ 	"gopkg.in/yaml.v2"
+ )
+@@ -17,9 +20,9 @@ type HostConfig struct {
+ 
+ type RootConfig struct {
+ 	mutex         sync.Mutex
+-	Address       string                 `yaml:"address"`
+-	Port          uint                   `yaml:"port"`
+-	MetricsPrefix string                 `yaml:"metrics_prefix"`
++	Address       string `yaml:"address"`
++	Port          uint   `yaml:"port"`
++	MetricsPrefix string `yaml:"metrics_prefix"`
+ 	Collect       struct {
+ 		System  bool `yaml:"system"`
+ 		Sensors bool `yaml:"sensors"`
+@@ -28,9 +31,29 @@ type RootConfig struct {
+ 		Storage bool `yaml:"storage"`
+ 		Memory  bool `yaml:"memory"`
+ 	} `yaml:"metrics"`
+-	Timeout       uint                   `yaml:"timeout"`
+-	Retries       uint                   `yaml:"retries"`
+-	Hosts         map[string]*HostConfig `yaml:"hosts"`
++	Timeout uint                   `yaml:"timeout"`
++	Retries uint                   `yaml:"retries"`
++	Hosts   map[string]*HostConfig `yaml:"hosts"`
++}
++
++func getEnv(envvar string, defvalue string) string {
++	value := os.Getenv(envvar)
++	if len(value) == 0 {
++		return defvalue
++	}
++	return value
++}
++
++func getEnvUint(envvar string, defvalue uint) uint {
++	value, err := strconv.Atoi(getEnv(envvar, fmt.Sprint(defvalue)))
++	if err != nil {
++		logging.Fatalf("Failed parse integer value: %s", err)
++	}
++	if value == 0 {
++		return defvalue
++	}
++
++	return uint(value)
+ }
+ 
+ func (config *RootConfig) GetHostCfg(target string) *HostConfig {
+@@ -70,29 +93,29 @@ func ReadConfigFile(fileName string) {
+ 	}
+ 
+ 	if Config.Address == "" {
+-		Config.Address = "0.0.0.0"
++		Config.Address = getEnv("IDRAC_EXPORTER_LISTEN_ADDRESS", "0.0.0.0")
+ 	}
+ 
+ 	if Config.Port == 0 {
+-		Config.Port = 9348
++		Config.Port = getEnvUint("IDRAC_EXPORTER_LISTEN_PORT", 9348)
+ 	}
+ 
+ 	if Config.Timeout == 0 {
+-		Config.Timeout = 10
++		Config.Timeout = getEnvUint("IDRAC_EXPORTER_TIMEOUT", 10)
+ 	}
+ 
+ 	if Config.Retries == 0 {
+-		Config.Retries = 1
++		Config.Retries = getEnvUint("IDRAC_EXPORTER_RETRIES", 1)
++	}
++
++	if Config.MetricsPrefix == "" {
++		Config.MetricsPrefix = getEnv("IDRAC_EXPORTER_PREFIX", "idrac")
+ 	}
+ 
+ 	if len(Config.Hosts) == 0 {
+ 		parseError("missing section", "hosts")
+ 	}
+ 
+-	if Config.MetricsPrefix == "" {
+-		Config.MetricsPrefix = "idrac"
+-	}
+-
+ 	for k, v := range Config.Hosts {
+ 		if v.Username == "" {
+ 			parseError("missing username for host", k)
diff --git a/pkgs/by-name/pr/prometheus-idrac-exporter/package.nix b/pkgs/by-name/pr/prometheus-idrac-exporter/package.nix
new file mode 100644
index 000000000000..cdd49bbace55
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-idrac-exporter/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "idrac_exporter";
+  version = "unstable-2023-06-29";
+
+  src = fetchFromGitHub {
+    owner = "mrlhansen";
+    repo = "idrac_exporter";
+    rev = "3b311e0e6d602fb0938267287f425f341fbf11da";
+    sha256 = "sha256-N8wSjQE25TCXg/+JTsvQk3fjTBgfXTiSGHwZWFDmFKc=";
+  };
+
+  vendorHash = "sha256-iNV4VrdQONq7LXwAc6AaUROHy8TmmloUAL8EmuPtF/o=";
+
+  patches = [ ./config-from-environment.patch ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  doCheck = true;
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) idrac; };
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Simple iDRAC exporter for Prometheus";
+    mainProgram = "idrac_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ codec ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/idrac-exporter.nix b/pkgs/servers/monitoring/prometheus/idrac-exporter.nix
deleted file mode 100644
index 67f6b18508a2..000000000000
--- a/pkgs/servers/monitoring/prometheus/idrac-exporter.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "idrac_exporter";
-  version = "unstable-2023-06-29";
-
-  src = fetchFromGitHub {
-    owner = "mrlhansen";
-    repo = "idrac_exporter";
-    rev = "3b311e0e6d602fb0938267287f425f341fbf11da";
-    sha256 = "sha256-N8wSjQE25TCXg/+JTsvQk3fjTBgfXTiSGHwZWFDmFKc=";
-  };
-
-  vendorHash = "sha256-iNV4VrdQONq7LXwAc6AaUROHy8TmmloUAL8EmuPtF/o=";
-
-  patches = [ ./idrac-exporter/config-from-environment.patch ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  doCheck = true;
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) idrac; };
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Simple iDRAC exporter for Prometheus";
-    mainProgram = "idrac_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ codec ];
-  };
-}
diff --git a/pkgs/servers/monitoring/prometheus/idrac-exporter/config-from-environment.patch b/pkgs/servers/monitoring/prometheus/idrac-exporter/config-from-environment.patch
deleted file mode 100644
index e3aa42480242..000000000000
--- a/pkgs/servers/monitoring/prometheus/idrac-exporter/config-from-environment.patch
+++ /dev/null
@@ -1,100 +0,0 @@
-diff --git a/internal/config/config.go b/internal/config/config.go
-index ba8f066..1c801cd 100644
---- a/internal/config/config.go
-+++ b/internal/config/config.go
-@@ -2,8 +2,11 @@ package config
- 
- import (
- 	"encoding/base64"
-+	"fmt"
- 	"os"
-+	"strconv"
- 	"sync"
-+
- 	"github.com/mrlhansen/idrac_exporter/internal/logging"
- 	"gopkg.in/yaml.v2"
- )
-@@ -17,9 +20,9 @@ type HostConfig struct {
- 
- type RootConfig struct {
- 	mutex         sync.Mutex
--	Address       string                 `yaml:"address"`
--	Port          uint                   `yaml:"port"`
--	MetricsPrefix string                 `yaml:"metrics_prefix"`
-+	Address       string `yaml:"address"`
-+	Port          uint   `yaml:"port"`
-+	MetricsPrefix string `yaml:"metrics_prefix"`
- 	Collect       struct {
- 		System  bool `yaml:"system"`
- 		Sensors bool `yaml:"sensors"`
-@@ -28,9 +31,29 @@ type RootConfig struct {
- 		Storage bool `yaml:"storage"`
- 		Memory  bool `yaml:"memory"`
- 	} `yaml:"metrics"`
--	Timeout       uint                   `yaml:"timeout"`
--	Retries       uint                   `yaml:"retries"`
--	Hosts         map[string]*HostConfig `yaml:"hosts"`
-+	Timeout uint                   `yaml:"timeout"`
-+	Retries uint                   `yaml:"retries"`
-+	Hosts   map[string]*HostConfig `yaml:"hosts"`
-+}
-+
-+func getEnv(envvar string, defvalue string) string {
-+	value := os.Getenv(envvar)
-+	if len(value) == 0 {
-+		return defvalue
-+	}
-+	return value
-+}
-+
-+func getEnvUint(envvar string, defvalue uint) uint {
-+	value, err := strconv.Atoi(getEnv(envvar, fmt.Sprint(defvalue)))
-+	if err != nil {
-+		logging.Fatalf("Failed parse integer value: %s", err)
-+	}
-+	if value == 0 {
-+		return defvalue
-+	}
-+
-+	return uint(value)
- }
- 
- func (config *RootConfig) GetHostCfg(target string) *HostConfig {
-@@ -70,29 +93,29 @@ func ReadConfigFile(fileName string) {
- 	}
- 
- 	if Config.Address == "" {
--		Config.Address = "0.0.0.0"
-+		Config.Address = getEnv("IDRAC_EXPORTER_LISTEN_ADDRESS", "0.0.0.0")
- 	}
- 
- 	if Config.Port == 0 {
--		Config.Port = 9348
-+		Config.Port = getEnvUint("IDRAC_EXPORTER_LISTEN_PORT", 9348)
- 	}
- 
- 	if Config.Timeout == 0 {
--		Config.Timeout = 10
-+		Config.Timeout = getEnvUint("IDRAC_EXPORTER_TIMEOUT", 10)
- 	}
- 
- 	if Config.Retries == 0 {
--		Config.Retries = 1
-+		Config.Retries = getEnvUint("IDRAC_EXPORTER_RETRIES", 1)
-+	}
-+
-+	if Config.MetricsPrefix == "" {
-+		Config.MetricsPrefix = getEnv("IDRAC_EXPORTER_PREFIX", "idrac")
- 	}
- 
- 	if len(Config.Hosts) == 0 {
- 		parseError("missing section", "hosts")
- 	}
- 
--	if Config.MetricsPrefix == "" {
--		Config.MetricsPrefix = "idrac"
--	}
--
- 	for k, v := range Config.Hosts {
- 		if v.Username == "" {
- 			parseError("missing username for host", k)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eeb0886ef15e..c14c0b9e3b80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-idrac-exporter = callPackage ../servers/monitoring/prometheus/idrac-exporter.nix { };
   prometheus-imap-mailstat-exporter =
     callPackage ../servers/monitoring/prometheus/imap-mailstat-exporter.nix
       { };
