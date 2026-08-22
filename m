From: "brokkoli" <brokkolidev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: exclude python multiprocessing sockets from tmpfiles cleanup
Date: Sat, 22 Aug 2026 15:31:39 +0000
Message-ID: <555428.patch.4093442be1fe@nixpkgs.nixlore.dev>
In-Reply-To: <555428@nixpkgs.nixlore.dev>
References: <555428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555428/commits/4093442be1fe7899864b6c961128dc42b4bae4e6
X-GitHub-Login: brokkohli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frigate runs with PrivateTmp = true. Frigate uses python's
multiprocessing
library to manage its detector processes. Python's multiprocessing
creates files in
/tmp/systemd-private-%b-*/tmp/pymp-*.

The following systemd default tmpfiles rules

        # /etc/tmpfiles.d/systemd-tmp.conf
        x /tmp/systemd-private-%b-*
        X /tmp/systemd-private-%b-*/tmp

        # /etc/tmpfiles.d/tmp.conf
        q /tmp 1777 root root 10d

clean out the python multiprocessing sockets that frigate uses.
this leads to a FileNotFoundError when frigate tries to restart
its detectors.

This adds a tmpfiles exclude rule to keep the sockets.
---
 nixos/modules/services/video/frigate.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 387dc965cbee..43941e64ac0d 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -802,5 +802,10 @@ in
         ProtectProc = "invisible";
       };
     };
+
+    systemd.tmpfiles.settings."frigate" = {
+      # prevent gc of multiprocessing forkserver socket due to default systemd tmpfiles rules
+      "/tmp/systemd-private-%b-${config.systemd.services.frigate.name}-*/tmp/pymp-*".x = { };
+    };
   };
 }
