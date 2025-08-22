From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] nixos/tests/iscsi: Explicitly disable systemd stage 1
Date: Fri, 22 Aug 2025 05:45:19 +0000
Message-ID: <435781.patch.e7a9b6a1a2fd@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781/commits/e7a9b6a1a2fdc37f97f122ebe388402d787dfd96
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/iscsi-multipath-root.nix | 1 +
 nixos/tests/iscsi-root.nix           | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/nixos/tests/iscsi-multipath-root.nix b/nixos/tests/iscsi-multipath-root.nix
index ba17ac64058e..90723bdbb604 100644
--- a/nixos/tests/iscsi-multipath-root.nix
+++ b/nixos/tests/iscsi-multipath-root.nix
@@ -186,6 +186,7 @@ in
         boot.initrd.extraFiles."etc/multipath/wwids".source =
           pkgs.writeText "wwids" "/3600140592b17c3f6b404168b082ceeb7/";
 
+        boot.initrd.systemd.enable = false;
         boot.iscsi-initiator = {
           discoverPortal = "target";
           name = initiatorName;
diff --git a/nixos/tests/iscsi-root.nix b/nixos/tests/iscsi-root.nix
index e8c98a39931c..571dbecad244 100644
--- a/nixos/tests/iscsi-root.nix
+++ b/nixos/tests/iscsi-root.nix
@@ -142,6 +142,8 @@ in
           };
         };
 
+        # No SCSI support in systemd stage 1 at present.
+        boot.initrd.systemd.enable = false;
         boot.iscsi-initiator = {
           discoverPortal = "target";
           name = initiatorName;
