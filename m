From: "Burfeind, Jan-Niklas" <jan-niklas.burfeind@sennheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.labgrid: Add systemd hardening test
Date: Fri, 20 Feb 2026 13:45:11 +0000
Message-ID: <492469.patch.ad603b16de0a@nixpkgs.nixlore.dev>
In-Reply-To: <492469@nixpkgs.nixlore.dev>
References: <492469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492469/commits/ad603b16de0a867412a3fc58d51e71a6a0f4fdaa
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to prevent unnoticed degradation.

The limit '11' matches the current exposure level '1.1'.
---
 nixos/tests/labgrid.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/labgrid.nix b/nixos/tests/labgrid.nix
index d92639fefa4b..1b405dc0c51c 100644
--- a/nixos/tests/labgrid.nix
+++ b/nixos/tests/labgrid.nix
@@ -57,5 +57,10 @@
           coordinator.wait_for_open_port(20408)
           out = client.succeed("labgrid-client places")
           assert_contains(out, "testplace")
+
+      with subtest("Check systemd hardening does not degrade unnoticed"):
+          exact_threshold = 11
+          out = coordinator.fail(f"systemd-analyze security labgrid-coordinator.service --threshold={exact_threshold-1}")
+          out = coordinator.succeed(f"systemd-analyze security labgrid-coordinator.service --threshold={exact_threshold}")
     '';
 }
