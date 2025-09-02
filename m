From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/multipass: wait for certificate creation in test
Date: Tue, 02 Sep 2025 08:18:54 +0000
Message-ID: <439454.patch.5aa37bc5ce1e@nixpkgs.nixlore.dev>
In-Reply-To: <439454@nixpkgs.nixlore.dev>
References: <439454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439454/commits/5aa37bc5ce1ea85df3d04ac278b6a3784ed4cc88
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/multipass.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/multipass.nix b/nixos/tests/multipass.nix
index 33919cde81ed..e65cc805a58f 100644
--- a/nixos/tests/multipass.nix
+++ b/nixos/tests/multipass.nix
@@ -30,6 +30,7 @@ in
     machine.wait_for_unit("sockets.target")
     machine.wait_for_unit("multipass.service")
     machine.wait_for_file("/var/lib/multipass/data/multipassd/network/multipass_subnet")
+    machine.wait_for_file("/var/lib/multipass/config/multipassd/multipass_root_cert.pem")
 
     # Wait for Multipass to settle
     machine.sleep(1)
