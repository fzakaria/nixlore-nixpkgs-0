From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etc-overlay: we can run the etc overlay tests with the default kernel now
Date: Mon, 29 Dec 2025 19:13:10 +0000
Message-ID: <475127.patch.6c5c3d85c7f9@nixpkgs.nixlore.dev>
In-Reply-To: <475127@nixpkgs.nixlore.dev>
References: <475127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475127/commits/6c5c3d85c7f93541509cea9e83bae28d28219843
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/activation/etc-overlay-immutable.nix | 1 -
 nixos/tests/activation/etc-overlay-mutable.nix   | 1 -
 2 files changed, 2 deletions(-)

diff --git a/nixos/tests/activation/etc-overlay-immutable.nix b/nixos/tests/activation/etc-overlay-immutable.nix
index 539010c4ad66..a76c1ad297da 100644
--- a/nixos/tests/activation/etc-overlay-immutable.nix
+++ b/nixos/tests/activation/etc-overlay-immutable.nix
@@ -26,7 +26,6 @@
       systemd.sysusers.enable = true;
       users.mutableUsers = false;
       boot.initrd.systemd.enable = true;
-      boot.kernelPackages = pkgs.linuxPackages_latest;
       time.timeZone = "Utc";
 
       # The standard resolvconf service tries to write to /etc and crashes,
diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
index be0c80da861a..21d7b7fa6f89 100644
--- a/nixos/tests/activation/etc-overlay-mutable.nix
+++ b/nixos/tests/activation/etc-overlay-mutable.nix
@@ -24,7 +24,6 @@
 
       # Prerequisites
       boot.initrd.systemd.enable = true;
-      boot.kernelPackages = pkgs.linuxPackages_latest;
 
       specialisation.new-generation.configuration = {
         environment.etc."newgen".text = "newgen";
