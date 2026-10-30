From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/forgejo: wait for SSH user manager shutdown
Date: Fri, 30 Oct 2026 20:41:44 +0000
Message-ID: <581130.patch.6a78c048194a@nixpkgs.nixlore.dev>
In-Reply-To: <581130@nixpkgs.nixlore.dev>
References: <581130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581130/commits/6a78c048194ac31a5abe01a9849fc61a9ef44e0f
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SSH pushes leave a transient forgejo user manager running until the logout delay expires. On aarch64, specialisation activation overlaps its shutdown, causing user activation to fail with destructive transactions and closed D-Bus connections (exit status 4).

Wait for the user runtime directory to disappear before activating the runner specialisation, so activation cannot race with logout teardown.

Validated forgejo-runner.tests.latest and forgejo-runner.tests.lts on aarch64-linux and x86_64-linux, and treefmt on the changed file.

Assisted-By: GitHub Copilot:gpt-6.1-sol
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
Copilot-Session: 4f0bfb33-8717-4210-9528-8718f79f132d
---
 nixos/tests/forgejo.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index 7c39fac06e47..5c7462f548ea 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -281,6 +281,8 @@ let
               server.succeed(f"echo {runner_registration.get("token")} > /forgejo-runner_token")
               server.succeed(f"echo {runner_registration.get("uuid")} > /forgejo-runner_uuid")
 
+              # Wait for SSH logout to finish stopping the user manager before activation.
+              server.wait_until_succeeds("test ! -d /run/user/$(id -u forgejo)")
               server.succeed("${serverSystem}/specialisation/forgejo-runner/bin/switch-to-configuration test")
               server.wait_for_unit("forgejo-runner-test.service")
               server.succeed("journalctl -o cat -u forgejo-runner-test.service | grep -q 'declared successfully'")
