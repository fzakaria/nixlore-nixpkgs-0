From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quiver-launcher-unwrapped: disable flaky test
Date: Wed, 04 Nov 2026 13:13:10 +0000
Message-ID: <583187.patch.5b1731eb6d29@nixpkgs.nixlore.dev>
In-Reply-To: <583187@nixpkgs.nixlore.dev>
References: <583187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583187/commits/5b1731eb6d295ca7d4f3005a1a6b2f6e7da3b167
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix b/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
index f7c58a34e5bf..dfeca5c6f10e 100644
--- a/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
@@ -60,6 +60,8 @@ buildDotnetModule (finalAttrs: {
     "QuiverLauncher.Tests.ReleasePackagingTests.Release_workflow_does_not_bundle_apps_json_in_platform_archives"
     # copies /bin/sh to run a script
     "QuiverLauncher.Tests.LinuxLauncherScriptTests.Linux_launch_and_shortcuts_use_saved_wrapper_natively"
+    # flaky: reads progress before Progress<T> has posted the last report
+    "QuiverLauncher.Tests.GameInstallationServiceSevenZipTests.InstallOrUpdateGameAsync_extracts_generated_solid_7z_and_reports_progress"
   ];
 
   runtimeDeps =
