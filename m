From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Tue, 17 Feb 2026 00:49:28 +0000
Message-ID: <488508.c3911236180@nixpkgs.nixlore.dev>
In-Reply-To: <488508@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#issuecomment-3911236180
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test this PR without having to rebuild everything in staging:

1. Navigate to the root of a Nixpkgs tree on the master branch
2. Create a worktree in a separate directory:

```console
git worktree add ../systemd-patches systemd-patches
```
3. Apply this patch: 

```patch
diff --git i/nixos/modules/module-list.nix w/nixos/modules/module-list.nix
index 9d81f8a6b674..62d6855e96cf 100644
--- i/nixos/modules/module-list.nix
+++ w/nixos/modules/module-list.nix
@@ -1999,4 +1999,7 @@
       ./image/repart.nix
     ];
   }
+  ({pkgs, ... }: {
+    systemd.package = pkgs.systemdTest;
+  })
 ]
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index 4a786b2e13f0..acc66ed34827 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -9139,6 +9139,15 @@ with pkgs;

   libsysprof-capture = callPackage ../development/tools/profiling/sysprof/capture.nix { };

+  systemdTest = callPackage ../../../systemd-patches/pkgs/os-specific/linux/systemd {
+    # break some cyclic dependencies
+    util-linux = util-linuxMinimal;
+    # provide a super minimal gnupg used for systemd-machined
+    gnupg = gnupg.override {
+      enableMinimal = true;
+      guiSupport = false;
+    };
+  };
   systemd = callPackage ../os-specific/linux/systemd {
     # break some cyclic dependencies
     util-linux = util-linuxMinimal;
```
4. Execute any test. All tests will now use the systemd from the worktree checkout.
