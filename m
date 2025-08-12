From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-runner: skip another alpine container test on aarch64-linux
Date: Tue, 12 Aug 2025 22:23:22 +0000
Message-ID: <433220.patch.44aa31dc464f@nixpkgs.nixlore.dev>
In-Reply-To: <433220@nixpkgs.nixlore.dev>
References: <433220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433220/commits/44aa31dc464f880a1751f99e8a0b55697bb99e0d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/actions/runner/pull/3940 has added support for
running node24 actions and also added a corresponding test that doesn't
work on aarch64-linux.

(cherry picked from commit 5c186716582fde770fa970276ea28d1e1469f5a9)
---
 pkgs/by-name/gi/github-runner/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index fdafacc3fcad..6593958c940f 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -206,6 +206,7 @@ buildDotnetModule (finalAttrs: {
     # "JavaScript Actions in Alpine containers are only supported on x64 Linux runners. Detected Linux Arm64"
     "GitHub.Runner.Common.Tests.Worker.StepHostL0.DetermineNodeRuntimeVersionInAlpineContainerAsync"
     "GitHub.Runner.Common.Tests.Worker.StepHostL0.DetermineNode20RuntimeVersionInAlpineContainerAsync"
+    "GitHub.Runner.Common.Tests.Worker.StepHostL0.DetermineNode24RuntimeVersionInAlpineContainerAsync"
   ]
   ++ lib.optionals finalAttrs.DOTNET_SYSTEM_GLOBALIZATION_INVARIANT [
     "GitHub.Runner.Common.Tests.ProcessExtensionL0.SuccessReadProcessEnv"
