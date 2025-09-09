From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/ifstate: add upstream initrd networking targets
Date: Tue, 09 Sep 2025 19:13:50 +0000
Message-ID: <441561.patch.bc846d64d206@nixpkgs.nixlore.dev>
In-Reply-To: <441561@nixpkgs.nixlore.dev>
References: <441561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441561/commits/bc846d64d206486da543074aac859d1c74dffd4b
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ifstate.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/networking/ifstate.nix b/nixos/modules/services/networking/ifstate.nix
index c697aaff9bc5..ef4a132ea2ed 100644
--- a/nixos/modules/services/networking/ifstate.nix
+++ b/nixos/modules/services/networking/ifstate.nix
@@ -254,6 +254,17 @@ in
             )
           ];
 
+          # https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/networkd.nix#L3444
+          additionalUpstreamUnits = [
+            "network-online.target"
+            "network-pre.target"
+            "network.target"
+            "nss-lookup.target"
+            "nss-user-lookup.target"
+            "remote-fs-pre.target"
+            "remote-fs.target"
+          ];
+
           services.ifstate-initrd = {
             description = "IfState initrd";
 
