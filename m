From: "Lach" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ceph: ensure mds directory exists
Date: Tue, 21 Apr 2026 21:10:56 +0000
Message-ID: <512195.patch.902e40ccc829@nixpkgs.nixlore.dev>
In-Reply-To: <512195@nixpkgs.nixlore.dev>
References: <512195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512195/commits/902e40ccc8293bd1885fcba6c2a1ec11a3feadbd
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ceph.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
index c5d7e365fe67..6c7b2bc0b9d0 100644
--- a/nixos/modules/services/network-filesystems/ceph.nix
+++ b/nixos/modules/services/network-filesystems/ceph.nix
@@ -482,6 +482,7 @@ in
           mode = "0770";
         };
         "/var/lib/ceph".d = defaultConfig;
+        "/var/lib/ceph/mds".d = lib.mkIf (cfg.mds.enable) defaultConfig;
         "/var/lib/ceph/mgr".d = lib.mkIf (cfg.mgr.enable) defaultConfig;
         "/var/lib/ceph/mon".d = lib.mkIf (cfg.mon.enable) defaultConfig;
         "/var/lib/ceph/osd".d = lib.mkIf (cfg.osd.enable) defaultConfig;
