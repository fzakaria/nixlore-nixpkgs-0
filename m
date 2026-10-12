From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.gitlab.runner: fix after removing podman runner
Date: Mon, 12 Oct 2026 08:00:18 +0000
Message-ID: <573093.patch.8045b1ef4441@nixpkgs.nixlore.dev>
In-Reply-To: <573093@nixpkgs.nixlore.dev>
References: <573093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573093/commits/8045b1ef44411b6284af3efe8995beab1efbd876
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab/runner.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/gitlab/runner.nix b/nixos/tests/gitlab/runner.nix
index ca12910d203d..86786f8e6831 100644
--- a/nixos/tests/gitlab/runner.nix
+++ b/nixos/tests/gitlab/runner.nix
@@ -151,8 +151,8 @@ in
 
       # Register all runners which are enabled.
       for name, tokenFile, enabled in [
-          ("shell", "${runnerConfigs.shell.tokenFile}", "${lib.boolToString runnerConfigs.shell.enabled}"),
-          ("podman", "${runnerConfigs.podman.tokenFile}", "${lib.boolToString runnerConfigs.podman.enabled}")]:
+          ("shell", "${runnerConfigs.shell.tokenFile}", "${lib.boolToString runnerConfigs.shell.enabled}")
+      ]:
         if enabled == "true":
           test_register_runner(name=name, tokenFile=tokenFile)
 
