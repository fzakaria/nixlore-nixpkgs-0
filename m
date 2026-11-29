From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.podman: fix error message in runc test
Date: Sun, 29 Nov 2026 14:13:51 +0000
Message-ID: <595051.patch.b0afc3bc3a08@nixpkgs.nixlore.dev>
In-Reply-To: <595051@nixpkgs.nixlore.dev>
References: <595051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595051/commits/b0afc3bc3a0865ced12cbe535a474f2e036f659e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/podman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 4ac27251f2a3..14dad1567d59 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -116,7 +116,7 @@ import ../make-test-python.nix (
           out = rootful.fail(
               "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10 2>&1"
           )
-          assert "requested OCI runtime runc is not available" in out, out
+          assert "default OCI runtime \"runc\" not found" in out, out
 
       with subtest("Run container as root with runc"):
           rootful_runc.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
