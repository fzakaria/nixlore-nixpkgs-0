From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add a dummy systemd service to the rootless container.
Date: Wed, 17 Sep 2025 17:48:28 +0000
Message-ID: <443816.patch.70a38d067070@nixpkgs.nixlore.dev>
In-Reply-To: <443816@nixpkgs.nixlore.dev>
References: <443816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443816/commits/70a38d067070e7ad324d288d39d51eb793a7a6fe
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures the network-online.target to be reached, which is normally
not the case without any actual network services. But podman waits for
this target to be reached when starting a rootless container (see
https://github.com/containers/podman/issues/24796 ).

While the tests still work, this change at least removes waiting for a
timeout.

As an aside, it also does not trigger the bug #443423.
---
 nixos/tests/podman/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 164f769b1fb0..395066253a6e 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -40,6 +40,17 @@ import ../make-test-python.nix (
           users.users.alice = {
             isNormalUser = true;
           };
+
+          # Needed as per https://github.com/containers/podman/issues/24796
+          # Else, the system will wait for a timeout.
+          systemd.services.podman-network-online-dummy = {
+            enable = true;
+            description = "This service simply activates network-online.target";
+            after = [ "network-online.target" ];
+            wants = [ "network-online.target" ];
+            wantedBy = [ "multi-user.target" ];
+            serviceConfig.ExecStart = "${pkgs.coreutils}/bin/true";
+          };
         };
       dns =
         { pkgs, ... }:
