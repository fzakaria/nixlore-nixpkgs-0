From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/systemd-networkd-vrf: fix race when checking routing tables
Date: Sun, 30 Aug 2026 17:52:49 +0000
Message-ID: <558121.patch.79d02968222b@nixpkgs.nixlore.dev>
In-Reply-To: <558121@nixpkgs.nixlore.dev>
References: <558121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558121/commits/79d02968222bc34627d85969c9b4e403c4c503de
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test only waits for network.target, which does not wait for
networkd to finish configuring the links. The routing table checks
could therefore run before the static routes were installed and fail
with an IndexError.

Assisted-by: Claude:claude-fable-5
---
 nixos/tests/systemd-networkd-vrf.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/tests/systemd-networkd-vrf.nix b/nixos/tests/systemd-networkd-vrf.nix
index 05225e457c1b..7829face5e85 100644
--- a/nixos/tests/systemd-networkd-vrf.nix
+++ b/nixos/tests/systemd-networkd-vrf.nix
@@ -146,6 +146,14 @@ in
     # Check that networkd properly configures the main routing table
     # and the routing tables for the VRF.
     with subtest("check vrf routing tables"):
+        # network.target does not wait for networkd to finish configuring
+        # the links, so the routes may not be installed yet.
+        def configured(dev):
+            status = json.loads(client.succeed(f"networkctl status --json=short {dev}"))
+            return status["AdministrativeState"] == "configured"
+
+        for dev in ["vrf1", "vrf2", "eth1", "eth2"]:
+            retry(lambda _: configured(dev))
         compare(
             client.succeed("ip --json -4 route list"),
             [
