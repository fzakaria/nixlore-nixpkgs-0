From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.systemd-sysupdate: fix race with networking
Date: Sat, 10 Oct 2026 02:35:50 +0000
Message-ID: <572325.patch.62eb26a3d7e3@nixpkgs.nixlore.dev>
In-Reply-To: <572325@nixpkgs.nixlore.dev>
References: <572325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572325/commits/62eb26a3d7e3ba5c41606ed3814ed62ffe91fa0d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `updatectl update` will only succeed when networking is available. If
this test is ran on a machine under heavy load, that may not be
available right away, so we explicitly wait for networking to be
available prior to updating.
---
 nixos/tests/systemd-sysupdate.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/systemd-sysupdate.nix b/nixos/tests/systemd-sysupdate.nix
index 5ab5da738171..b1f3de171084 100644
--- a/nixos/tests/systemd-sysupdate.nix
+++ b/nixos/tests/systemd-sysupdate.nix
@@ -56,14 +56,19 @@ in
       };
 
       environment.etc."systemd/import-pubring.gpg".source = "${gpgKeyring}/pubkey.gpg";
+
+      systemd.targets.network-online.wantedBy = [ "multi-user.target" ];
     };
   };
 
   testScript = ''
+    import datetime as dt
+
     server.wait_for_unit("nginx.service")
+    target.wait_for_unit("network-online.target")
 
     print(target.succeed("updatectl list"))
     target.succeed("updatectl update")
-    assert "nixos" in target.wait_until_succeeds("cat /nixos_1.txt", timeout=5)
+    assert "nixos" in target.wait_until_succeeds("cat /nixos_1.txt", timeout=dt.timedelta(seconds=5))
   '';
 }
