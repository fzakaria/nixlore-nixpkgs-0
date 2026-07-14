From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flytectl: 0.9.8 -> 1.16.8
Date: Tue, 14 Jul 2026 06:56:23 +0000
Message-ID: <541717.patch.a62c15c6a660@nixpkgs.nixlore.dev>
In-Reply-To: <541717@nixpkgs.nixlore.dev>
References: <541717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541717/commits/a62c15c6a660790855b2d2628cfb24b7515318ef
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/flyteorg/flyte/compare/flytectl/v0.9.8...v1.16.8

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fl/flytectl/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
index f89e4029172f..6e5eab264c63 100644
--- a/pkgs/by-name/fl/flytectl/package.nix
+++ b/pkgs/by-name/fl/flytectl/package.nix
@@ -9,18 +9,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "flytectl";
-  version = "0.9.8";
+  version = "1.16.8";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "flyteorg";
     repo = "flyte";
-    tag = "flytectl/v${finalAttrs.version}";
-    hash = "sha256-p6fU+BLvhwK+4zDNBy4jwtvIll+s4jXmpYIF1mfeoB4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C1VrRdjX33NRqBEAYnmxav9UNECyyQDd+XKtJwYoWFI=";
   };
 
-  vendorHash = "sha256-h4L8BFzRiph4SBffVRH9TU5j7k+CZGshOV160mENAL0=";
+  vendorHash = "sha256-FJPvi+mfCUQFUu7Ikr2FmvuxEyi7GEer8ceOF9UulBE=";
 
   sourceRoot = "${finalAttrs.src.name}/flytectl";
 
@@ -29,8 +29,8 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-X github.com/flyteorg/flyte/flytestdlib/version.Version=v${finalAttrs.version}"
-    "-X github.com/flyteorg/flyte/flytestdlib/version.Build=${finalAttrs.src.tag}"
-    "-X github.com/flyteorg/flyte/flytestdlib/version.BuildTime=1970-01-01"
+    "-X github.com/flyteorg/flyte/flytestdlib/version.Build=${finalAttrs.src.rev}"
+    "-X github.com/flyteorg/flyte/flytestdlib/version.BuildTime=1970-01-01T00:00:00Z"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
