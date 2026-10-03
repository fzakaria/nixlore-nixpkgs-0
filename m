From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/tenstorrent: init
Date: Sat, 03 Oct 2026 11:26:23 +0000
Message-ID: <569761.patch.a5b96a095fb2@nixpkgs.nixlore.dev>
In-Reply-To: <569761@nixpkgs.nixlore.dev>
References: <569761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569761/commits/a5b96a095fb20b229a79b463867b1f068e11719e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                                  | 4 ++++
 pkgs/by-name/lu/luwen/package.nix                          | 1 +
 pkgs/by-name/tt/tt-burnin/package.nix                      | 1 +
 pkgs/by-name/tt/tt-logger/package.nix                      | 1 +
 pkgs/by-name/tt/tt-metal/package.nix                       | 1 +
 pkgs/by-name/tt/tt-smi/package.nix                         | 1 +
 pkgs/by-name/tt/tt-system-tools/package.nix                | 1 +
 pkgs/by-name/tt/tt-topology/package.nix                    | 1 +
 pkgs/by-name/tt/tt-umd/package.nix                         | 1 +
 pkgs/development/python-modules/tt-flash/default.nix       | 1 +
 pkgs/development/python-modules/tt-perf-report/default.nix | 1 +
 pkgs/development/python-modules/ttnn/default.nix           | 1 +
 pkgs/development/python-modules/vllm-tt-plugin/default.nix | 1 +
 pkgs/os-specific/linux/tt-kmd/default.nix                  | 1 +
 14 files changed, 17 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 943dedca55f1..ead4aae501f7 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -768,6 +768,10 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  tenstorrent = {
+    github = "tenstorrent";
+  };
+
   test-driver = {
     github = "test-driver";
     enableFeatureFreezePing = true;
diff --git a/pkgs/by-name/lu/luwen/package.nix b/pkgs/by-name/lu/luwen/package.nix
index a91d05c01838..9485e907b3c9 100644
--- a/pkgs/by-name/lu/luwen/package.nix
+++ b/pkgs/by-name/lu/luwen/package.nix
@@ -25,6 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Tenstorrent system interface tools";
     homepage = "https://github.com/tenstorrent/luwen";
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     license = lib.licenses.asl20;
   };
diff --git a/pkgs/by-name/tt/tt-burnin/package.nix b/pkgs/by-name/tt/tt-burnin/package.nix
index c215a58fb6bc..4b1ee48fb514 100644
--- a/pkgs/by-name/tt/tt-burnin/package.nix
+++ b/pkgs/by-name/tt/tt-burnin/package.nix
@@ -41,6 +41,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
     description = "Command line utility to run a high power consumption workload on TT devices";
     homepage = "https://github.com/tenstorrent/tt-burnin";
     changelog = "https://github.com/tenstorrent/tt-burnin/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     license = lib.licenses.asl20;
   };
diff --git a/pkgs/by-name/tt/tt-logger/package.nix b/pkgs/by-name/tt/tt-logger/package.nix
index ddebe0b5cac3..9381dc1b70ab 100644
--- a/pkgs/by-name/tt/tt-logger/package.nix
+++ b/pkgs/by-name/tt/tt-logger/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Flexible and performant C++ logging library for Tenstorrent projects";
     homepage = "https://github.com/tenstorrent/tt-logger";
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/tt/tt-metal/package.nix b/pkgs/by-name/tt/tt-metal/package.nix
index 4372e08d0058..ac8d51c49738 100644
--- a/pkgs/by-name/tt/tt-metal/package.nix
+++ b/pkgs/by-name/tt/tt-metal/package.nix
@@ -108,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "TT-NN operator library, and TT-Metalium low level kernel programming model";
     homepage = "https://github.com/tenstorrent/tt-metal";
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/tt/tt-smi/package.nix b/pkgs/by-name/tt/tt-smi/package.nix
index 98a7de43b4ce..5b8c93eb5787 100644
--- a/pkgs/by-name/tt/tt-smi/package.nix
+++ b/pkgs/by-name/tt/tt-smi/package.nix
@@ -51,6 +51,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Tenstorrent console based hardware information program";
     homepage = "https://github.com/tenstorrent/tt-smi";
     changelog = "https://github.com/tenstorrent/tt-smi/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     license = lib.licenses.asl20;
   };
diff --git a/pkgs/by-name/tt/tt-system-tools/package.nix b/pkgs/by-name/tt/tt-system-tools/package.nix
index 81eebe663c7d..2a472fa8a1c0 100644
--- a/pkgs/by-name/tt/tt-system-tools/package.nix
+++ b/pkgs/by-name/tt/tt-system-tools/package.nix
@@ -43,6 +43,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "System tools for Tenstorrent cards";
     homepage = "https://github.com/tenstorrent/tt-system-tools";
     changelog = "https://github.com/tenstorrent/tt-system-tools/blob/${finalAttrs.src.tag}/debian/changelog";
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/tt/tt-topology/package.nix b/pkgs/by-name/tt/tt-topology/package.nix
index f3ca9a9e16ec..58478fd7f7ea 100644
--- a/pkgs/by-name/tt/tt-topology/package.nix
+++ b/pkgs/by-name/tt/tt-topology/package.nix
@@ -60,6 +60,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Command line utility used to flash multiple NB cards on a system to use specific eth routing configurations";
     homepage = "https://github.com/tenstorrent/tt-topology";
     changelog = "https://github.com/tenstorrent/tt-topology/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     license = lib.licenses.asl20;
   };
diff --git a/pkgs/by-name/tt/tt-umd/package.nix b/pkgs/by-name/tt/tt-umd/package.nix
index 09370f83a208..f3a4358598f0 100644
--- a/pkgs/by-name/tt/tt-umd/package.nix
+++ b/pkgs/by-name/tt/tt-umd/package.nix
@@ -108,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "User-Mode Driver for Tenstorrent hardware";
     homepage = "https://github.com/tenstorrent/tt-umd";
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/python-modules/tt-flash/default.nix b/pkgs/development/python-modules/tt-flash/default.nix
index 9ef363561095..a8d727359504 100644
--- a/pkgs/development/python-modules/tt-flash/default.nix
+++ b/pkgs/development/python-modules/tt-flash/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://tenstorrent.com";
     downloadPage = "https://github.com/tenstorrent/tt-flash";
     changelog = "https://github.com/tenstorrent/tt-flash/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     license = lib.licenses.asl20;
   };
diff --git a/pkgs/development/python-modules/tt-perf-report/default.nix b/pkgs/development/python-modules/tt-perf-report/default.nix
index 1535db15f8aa..56a46ee9b8f2 100644
--- a/pkgs/development/python-modules/tt-perf-report/default.nix
+++ b/pkgs/development/python-modules/tt-perf-report/default.nix
@@ -44,6 +44,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/tenstorrent/tt-perf-report";
     changelog = "https://github.com/tenstorrent/tt-perf-report/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ mert-kurttutan ];
     mainProgram = "tt-perf-report";
   };
diff --git a/pkgs/development/python-modules/ttnn/default.nix b/pkgs/development/python-modules/ttnn/default.nix
index e77ee5ac4493..adf682d954ff 100644
--- a/pkgs/development/python-modules/ttnn/default.nix
+++ b/pkgs/development/python-modules/ttnn/default.nix
@@ -87,6 +87,7 @@ buildPythonPackage {
     changelog = "https://github.com/tenstorrent/tt-metal/releases/tag/v${tt-metal'.version}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ liberodark ];
   };
 }
diff --git a/pkgs/development/python-modules/vllm-tt-plugin/default.nix b/pkgs/development/python-modules/vllm-tt-plugin/default.nix
index fb0a2c157388..8aa14f457a8b 100644
--- a/pkgs/development/python-modules/vllm-tt-plugin/default.nix
+++ b/pkgs/development/python-modules/vllm-tt-plugin/default.nix
@@ -85,6 +85,7 @@ buildPythonPackage (finalAttrs: {
     description = "Tenstorrent backend plugin for vLLM";
     homepage = "https://github.com/tenstorrent/vllm-tt-plugin";
     license = lib.licenses.asl20;
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ liberodark ];
     platforms = lib.platforms.linux;
     problems = lib.optionalAttrs (!lib.elem vllm.version supportedVllmVersions) {
diff --git a/pkgs/os-specific/linux/tt-kmd/default.nix b/pkgs/os-specific/linux/tt-kmd/default.nix
index bebefc98849a..4e82551189a5 100644
--- a/pkgs/os-specific/linux/tt-kmd/default.nix
+++ b/pkgs/os-specific/linux/tt-kmd/default.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Tenstorrent Kernel Module";
     homepage = "https://github.com/tenstorrent/tt-kmd";
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
