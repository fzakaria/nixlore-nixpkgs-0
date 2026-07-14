From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flytectl: drop due to upstream archival since May 31, 2024
Date: Tue, 14 Jul 2026 06:29:37 +0000
Message-ID: <541712.patch.aadca202b0f0@nixpkgs.nixlore.dev>
In-Reply-To: <541712@nixpkgs.nixlore.dev>
References: <541712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541712/commits/aadca202b0f0108670431a3beb8d39fa663af5b7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fl/flytectl/package.nix | 65 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/fl/flytectl/package.nix

diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
deleted file mode 100644
index 4a284a00ad29..000000000000
--- a/pkgs/by-name/fl/flytectl/package.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  stdenv,
-  testers,
-  flytectl,
-}:
-buildGoModule (finalAttrs: {
-  pname = "flytectl";
-  version = "0.9.8";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "flyteorg";
-    repo = "flyte";
-    tag = "flytectl/v${finalAttrs.version}";
-    hash = "sha256-p6fU+BLvhwK+4zDNBy4jwtvIll+s4jXmpYIF1mfeoB4=";
-  };
-
-  vendorHash = "sha256-h4L8BFzRiph4SBffVRH9TU5j7k+CZGshOV160mENAL0=";
-
-  sourceRoot = "${finalAttrs.src.name}/flytectl";
-
-  subPackages = [ "." ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/flyteorg/flyte/flytestdlib/version.Version=v${finalAttrs.version}"
-    "-X github.com/flyteorg/flyte/flytestdlib/version.Build=${finalAttrs.src.tag}"
-    "-X github.com/flyteorg/flyte/flytestdlib/version.BuildTime=1970-01-01"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  # Tests require network and file system access
-  doCheck = false;
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd flytectl \
-      --bash <($out/bin/flytectl completion bash) \
-      --fish <($out/bin/flytectl completion fish) \
-      --zsh <($out/bin/flytectl completion zsh)
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "flytectl version";
-    version = "v${finalAttrs.version}";
-  };
-
-  meta = {
-    description = "Command-line interface for Flyte, a cloud-native workflow orchestration platform";
-    downloadPage = "https://github.com/flyteorg/flyte";
-    homepage = "https://flyte.org/";
-    changelog = "https://github.com/flyteorg/flyte/releases/tag/flytectl%2Fv${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.mcuste ];
-    mainProgram = "flytectl";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4659ad0ae3a0..cd59fd89890c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -803,6 +803,7 @@ mapAliases {
   flutter324 = throw "flutter324 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-10-28
   flutter326 = throw "flutter326 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-06-08
   flutter327 = throw "flutter327 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-10-28
+  flytectl = throw "flytectl has been archived upstream since May 31, 2024."; # Added 2026-07-13
   fmsynth = throw "'fmsynth' has been removed as it was broken and unmaintained both upstream and in nixpkgs."; # Added 2025-09-01
   follow = warnAlias "follow has been renamed to folo" folo; # Added 2025-05-18
   fondo = throw "'fondo' has been removed as it was unmaintained upstream and depended on libsoup 2.4"; # Added 2026-06-07
