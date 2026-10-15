From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roadrunner: 2025.1.15 -> 3.0.0
Date: Thu, 15 Oct 2026 07:56:16 +0000
Message-ID: <574340.patch.eedcabca843b@nixpkgs.nixlore.dev>
In-Reply-To: <574340@nixpkgs.nixlore.dev>
References: <574340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574340/commits/eedcabca843b7582a2c602afebad3ff70024bd28
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex-cli 0.162.1 (deepseek-flash)
---
 doc/release-notes/rl-2611.section.md   |  9 +++++++++
 pkgs/by-name/ro/roadrunner/package.nix | 12 ++++++------
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 9c361ab716fa..d035f9aa08d8 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -29,6 +29,15 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `roadrunner` has been updated from 2025.1.15 to 3.0.0, which contains several breaking changes:
+  - Middleware in `http.middleware` now run left to right; reverse the list to keep the previous order.
+  - The Zipkin tracing exporter has been removed; use OTLP.
+  - Goridge v4 removes the MessagePack codec; use JSON, protobuf, Gob, or raw payloads for RPC.
+  - The AMQP driver requires named connections with `config.connection`, and `config.version` has been removed.
+  - The TCP plugin is not supported; applications using `tcp:` must stay on RoadRunner v2025.
+
+  See the [upstream migration guide](https://github.com/roadrunner-server/docs/blob/release/v3/intro/v3-migration.md) for details.
+
 - The `dxvk` Wine setup wrapper now uses DXVK 3.x on Linux. DXVK 3.x requires Wine 10.0 or newer and a Vulkan 1.4-capable driver, and removes the `DXVK_FRAME_RATE` environment variable; use `dxvk.maxFrameRate` instead.
   The native library is available as `dxvk_3`. The `dxvk_1` and `dxvk_2` packages remain available for older hardware and applications.
   See the [upstream release notes](https://github.com/doitsujin/dxvk/releases/tag/v3.0) for details.
diff --git a/pkgs/by-name/ro/roadrunner/package.nix b/pkgs/by-name/ro/roadrunner/package.nix
index f5169615b732..b5178bb2a3ba 100644
--- a/pkgs/by-name/ro/roadrunner/package.nix
+++ b/pkgs/by-name/ro/roadrunner/package.nix
@@ -1,30 +1,30 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "roadrunner";
-  version = "2025.1.15";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "roadrunner-server";
     repo = "roadrunner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T7JWA/O25s7A/jSrWJJF4oJbQD0hQyCRt6vFiuz8kwE=";
+    hash = "sha256-6x+K591t5zhHKk0ZBvpsdtH2qcuhmq2HCFXMoaodwY8=";
   };
 
-  vendorHash = "sha256-OhfqfLYHCoBU8QyrpaHwKXtGZf5eK8ocfTyjtZxsgSg=";
+  vendorHash = "sha256-LYHjx3ur1Qf0FPsndSKQNa04gursoAPv/Hdbt1+vsUg=";
   env.GOWORK = "off";
 
   subPackages = [ "cmd/rr" ];
 
   # Flags as provided by the build automation of the project:
-  # https://github.com/roadrunner-server/roadrunner/blob/3853ad693522e82d53d62950e5f1315402c910f2/.github/workflows/release.yml#L82
+  # https://github.com/roadrunner-server/roadrunner/blob/c8f9cfd9510b748238b2fc6dd009ad3726f09e36/.github/workflows/release.yml#L82
   ldflags = [
     "-s"
     "-X=github.com/roadrunner-server/roadrunner/v${lib.versions.major finalAttrs.version}/internal/meta.version=${finalAttrs.version}"
