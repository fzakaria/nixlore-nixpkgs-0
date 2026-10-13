From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-cpp: switch default ABI to C++20
Date: Tue, 13 Oct 2026 06:54:43 +0000
Message-ID: <573511.patch.a7b80ea1018e@nixpkgs.nixlore.dev>
In-Reply-To: <573511@nixpkgs.nixlore.dev>
References: <573511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573511/commits/a7b80ea1018e8756521ac889d3ab83bc47f19db9
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          | 2 ++
 pkgs/by-name/op/opentelemetry-cpp/package.nix | 7 +++++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index b9a8378c0617..974ae4f737e5 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -388,6 +388,8 @@
 
 - `nixos-version` now supports `--kernel-version` to show the configured kernel version and `--specialisations` to list specialisation names separated by spaces. Its `--json` output also includes this information when available.
 
+- `opentelemetry-cpp` has been changed to use the C++20 ABI by default. If C++20 is too new for a downstream package, override `cxxStandard = null` for the old behaviour.
+
 - Emacs loads the `early-default` library after `early-init.el`.
   Users can add `early-init.el` via `emacs.pkgs.withPackages`
   by packaging `early-init.el` into a library named `early-default`.
diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index 34fb9ae7027f..42ac67f62ac8 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -11,7 +11,7 @@
   prometheus-cpp,
   nlohmann_json,
   nix-update-script,
-  cxxStandard ? null,
+  cxxStandard ? "20",
   enableHttp ? false,
   enableGrpc ? false,
   enablePrometheus ? false,
@@ -67,6 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # TODO remove when https://github.com/NixOS/nixpkgs/pull/573523 is fixed
+  enableParallelChecking = false;
+
   checkInputs = [
     gtest
   ];
@@ -85,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (cxxStandard != null) [
     (lib.cmakeFeature "CMAKE_CXX_STANDARD" cxxStandard)
-    (lib.cmakeFeature "WITH_STL" "CXX${cxxStandard}")
+    (lib.cmakeFeature "OTELCPP_WITH_STL" "CXX${cxxStandard}")
   ];
 
   outputs = [
