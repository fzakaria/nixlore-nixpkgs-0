From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.podman: use docker 29
Date: Tue, 02 Jun 2026 20:32:27 +0000
Message-ID: <527284.patch.3bf746dabdc2@nixpkgs.nixlore.dev>
In-Reply-To: <527284@nixpkgs.nixlore.dev>
References: <527284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527284/commits/3bf746dabdc26c108529eb2b92e786f5aa586ed2
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes eval with disabled insecure packages
---
 nixos/tests/podman/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 2f2788591574..eb17115c1956 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -62,7 +62,8 @@ import ../make-test-python.nix (
           virtualisation.podman.dockerSocket.enable = true;
 
           environment.systemPackages = [
-            pkgs.docker-client
+            # docker-client for docker 29
+            (pkgs.docker_29.override { clientOnly = true; })
           ];
 
           users.users.alice = {
