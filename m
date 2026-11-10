From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/machinectl: Fix build
Date: Tue, 10 Nov 2026 23:25:14 +0000
Message-ID: <586462.patch.bb3dd522b66a@nixpkgs.nixlore.dev>
In-Reply-To: <586462@nixpkgs.nixlore.dev>
References: <586462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586462/commits/bb3dd522b66a886eabd8c6aa911eaf5b990152e5
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix is needed after https://github.com/NixOS/nixpkgs/pull/553728 and 2GB
wasn't enough disk space for the test to complete.
---
 nixos/tests/systemd-machinectl.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
index 2145f0b1317a..6f74384ed22b 100644
--- a/nixos/tests/systemd-machinectl.nix
+++ b/nixos/tests/systemd-machinectl.nix
@@ -154,7 +154,7 @@ in
         profile-host-nspawn
         profile-host-vmspawn
       ];
-
+      nix.enable = true;
       # do not try to access cache.nixos.org
       nix.settings.substituters = lib.mkForce [ ];
 
@@ -168,7 +168,7 @@ in
         vmSharedSystem
       ];
 
-      virtualisation.diskSize = 2048;
+      virtualisation.diskSize = 3072;
 
       systemd.tmpfiles.rules = [
         "d /var/lib/machines/shared-decl 0755 root root - -"
