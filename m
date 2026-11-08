From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/systemd-nsresourced-mountfsd: support latest kernel
Date: Sun, 08 Nov 2026 03:39:32 +0000
Message-ID: <584820.patch.04bf4f8f3f2b@nixpkgs.nixlore.dev>
In-Reply-To: <584820@nixpkgs.nixlore.dev>
References: <584820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584820/commits/04bf4f8f3f2bd38036123f37b14f97c7c312d178
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                    | 4 ++++
 nixos/tests/systemd-nsresourced-mountfsd.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8761807ba084..2b062e1a0fe9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1008,6 +1008,10 @@ in
     imports = [ ./login.nix ];
     _module.args.latestKernel = true;
   };
+  latestKernel.systemd-nsresourced-mountfsd = runTest {
+    imports = [ ./systemd-nsresourced-mountfsd.nix ];
+    _module.args.latestKernel = true;
+  };
   lauti = runTest ./lauti.nix;
   lavalink = runTest ./lavalink.nix;
   leaps = runTest ./leaps.nix;
diff --git a/nixos/tests/systemd-nsresourced-mountfsd.nix b/nixos/tests/systemd-nsresourced-mountfsd.nix
index e8afb3aced17..9b372099e211 100644
--- a/nixos/tests/systemd-nsresourced-mountfsd.nix
+++ b/nixos/tests/systemd-nsresourced-mountfsd.nix
@@ -1,6 +1,7 @@
 {
   lib,
   pkgs,
+  latestKernel,
   ...
 }:
 
@@ -9,7 +10,10 @@
 
   meta.maintainers = with lib.maintainers; [ raitobezarius ];
 
+  _module.args.latestKernel = lib.mkDefault false;
+
   nodes.machine = { config, ... }: {
+    boot.kernelPackages = lib.mkIf latestKernel pkgs.linuxPackages_latest;
     # Currently, kernel BTF enabled systemd is not the default yet.
     systemd.package = config.boot.kernelPackages.systemd;
     systemd.additionalUpstreamSystemUnits = [
