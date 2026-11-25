From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/tests/ghostunnel{,-modular}: restart the servers after the copy
Date: Wed, 25 Nov 2026 18:29:24 +0000
Message-ID: <593212.patch.a760fdf591d4@nixpkgs.nixlore.dev>
In-Reply-To: <593212@nixpkgs.nixlore.dev>
References: <593212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593212/commits/a760fdf591d4c51d27ec6319c1d1326c403dc51b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The servers start before the test copies their certificates, so the
first start fails on LoadCredential. The NixOS module's servers restart
every 100 ms, so they can reach systemd's start limit and stay failed
before the copy. The modular service retries after 5 seconds, so the
first request can arrive before the retry. The test restarts the
servers after the copy, as podman-tls-ghostunnel does, and waits for
them to listen.

The services have this flaw outside the test too.
Socket activation and a wait for the certificate files could fix this,
but that is a larger change.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Robert Hensing <robert@roberthensing.nl>
---
 nixos/tests/ghostunnel-modular.nix | 6 ++++++
 nixos/tests/ghostunnel.nix         | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/nixos/tests/ghostunnel-modular.nix b/nixos/tests/ghostunnel-modular.nix
index 7fa301168a46..92df955ef884 100644
--- a/nixos/tests/ghostunnel-modular.nix
+++ b/nixos/tests/ghostunnel-modular.nix
@@ -99,6 +99,12 @@
     service.wait_for_unit("multi-user.target")
     client.wait_for_unit("multi-user.target")
 
+    # The servers start before the certificates are copied, and retry only
+    # every 5 seconds. Restart them now that the files exist.
+    service.succeed("systemctl reset-failed && systemctl restart ghostunnel-plain-old ghostunnel-client-cert")
+    service.wait_for_open_port(443)
+    service.wait_for_open_port(1443)
+
     # Check assumptions before the real test
     client.succeed("bash -c 'diff <(curl -v --no-progress-meter http://backend/hi.txt) <(echo hi)'")
 
diff --git a/nixos/tests/ghostunnel.nix b/nixos/tests/ghostunnel.nix
index 58749591ffbc..74ad584b312b 100644
--- a/nixos/tests/ghostunnel.nix
+++ b/nixos/tests/ghostunnel.nix
@@ -93,6 +93,12 @@
     service.wait_for_unit("multi-user.target")
     client.wait_for_unit("multi-user.target")
 
+    # The servers start before the certificates are copied, and can reach
+    # systemd's start limit before then. Restart them now that the files exist.
+    service.succeed("systemctl reset-failed && systemctl restart ghostunnel-server-plain-old ghostunnel-server-client-cert")
+    service.wait_for_open_port(443)
+    service.wait_for_open_port(1443)
+
     # Check assumptions before the real test
     client.succeed("bash -c 'diff <(curl -v --no-progress-meter http://backend/hi.txt) <(echo hi)'")
 
