From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] nixos/nfs: move dir creation out of start script
Date: Thu, 09 Oct 2025 10:01:50 +0000
Message-ID: <450232.patch.f5ecd947a990@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232/commits/f5ecd947a990aa5b199197623fae2ec61dce26b4
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/nfsd.nix     | 24 +++++++------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/nfsd.nix b/nixos/modules/services/network-filesystems/nfsd.nix
index 38986dcd85f8..c371def20205 100644
--- a/nixos/modules/services/network-filesystems/nfsd.nix
+++ b/nixos/modules/services/network-filesystems/nfsd.nix
@@ -151,26 +151,20 @@ in
     systemd.services.nfs-server = {
       enable = true;
       wantedBy = [ "multi-user.target" ];
-
-      preStart = ''
-        mkdir -p /var/lib/nfs/v4recovery
-      '';
+      serviceConfig.StateDirectory = [ "nfs/v4recovery" ];
     };
 
     systemd.services.nfs-mountd = {
       enable = true;
       restartTriggers = [ exports ];
-
-      preStart = ''
-        mkdir -p /var/lib/nfs
-
-        ${lib.optionalString cfg.createMountPoints ''
-          # create export directories:
-          # skip comments, take first col which may either be a quoted
-          # "foo bar" or just foo (-> man export)
-          sed '/^#.*/d;s/^"\([^"]*\)".*/\1/;t;s/[ ].*//' ${exports} \
-          | xargs -d '\n' mkdir -p
-        ''}
+      serviceConfig.StateDirectory = [ "nfs" ];
+
+      preStart = lib.optionalString cfg.createMountPoints ''
+        # create export directories:
+        # skip comments, take first col which may either be a quoted
+        # "foo bar" or just foo (-> man export)
+        sed '/^#.*/d;s/^"\([^"]*\)".*/\1/;t;s/[ ].*//' ${exports} \
+        | xargs -d '\n' mkdir -p
       '';
     };
 
