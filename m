From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 260.2 -> 260.4
Date: Sat, 19 Sep 2026 08:50:21 +0000
Message-ID: <558350.c5740590616@nixpkgs.nixlore.dev>
In-Reply-To: <558350@nixpkgs.nixlore.dev>
References: <558350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558350#issuecomment-5740590616
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do I blame this PR?  The rebuild as-is is quite large, but I tested that this cheap-ish diff fixes the test:
```diff
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -244,7 +244,9 @@
 
   options.systemd = {
 
-    package = mkPackageOption pkgs "systemd" { };
+    package = mkPackageOption pkgs "systemd" {
+      default = [ "systemd_prev" ];
+    };
 
     enableStrictShellChecks = mkEnableOption "" // {
       description = ''
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8386,6 +8386,16 @@
 
   libsysprof-capture = callPackage ../development/tools/profiling/sysprof/capture.nix { };
 
+  systemd_prev = systemd.overrideAttrs (_: rec {
+    version = "260.2";
+    src = fetchFromGitHub {
+      owner = "systemd";
+      repo = "systemd";
+      rev = "v${version}";
+      hash = "sha256-NXmmSV7/9WIW6C8wjdOwaerCy4v7Zcrd8+XDzcS8rEk=";
+    };
+  });
+
   systemd = callPackage ../os-specific/linux/systemd {
     # break some cyclic dependencies
     util-linux = util-linuxMinimal;
```
