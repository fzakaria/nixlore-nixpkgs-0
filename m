From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/podman: Add test for rootful --userns=auto
Date: Tue, 30 Sep 2025 09:03:41 +0000
Message-ID: <447424.patch.ef434965056e@nixpkgs.nixlore.dev>
In-Reply-To: <447424@nixpkgs.nixlore.dev>
References: <447424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447424/commits/ef434965056e577342bbd9a4e89e6d5de885216b
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/podman/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 2f2788591574..cea4e73427c1 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -119,6 +119,15 @@ import ../make-test-python.nix (
           rootful.succeed("podman stop sleeping")
           rootful.succeed("podman rm sleeping")
 
+      with subtest("Run container with --userns=auto"):
+          rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+          rootful.succeed(
+              "podman run -d --userns=auto --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+          )
+          rootful.succeed("podman ps | grep sleeping")
+          rootful.succeed("podman stop sleeping")
+          rootful.succeed("podman rm sleeping")
+
       # now without installed runc
       with subtest("Run runc-less container as root with runc"):
           rootful_norunc.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
