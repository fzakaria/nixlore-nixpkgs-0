From: "Gaute Ravndal" <gaute.ravndal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/fish: test nixos-env-preinit.fish
Date: Fri, 02 Jan 2026 14:15:32 +0000
Message-ID: <476244.patch.2323e56138cf@nixpkgs.nixlore.dev>
In-Reply-To: <476244@nixpkgs.nixlore.dev>
References: <476244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476244/commits/2323e56138cf74a283f38ab6839e8ecf387a3245
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fish 4.3.1 broke preinit, and with it `environment.variables` in a fresh
login shell.

(cherry picked from commit a19a1fa394bec9d6bf1de85fd5be2ec4fb89ae83)
---
 nixos/tests/fish.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/fish.nix b/nixos/tests/fish.nix
index 36dfd6b373d9..a134bf1f68c1 100644
--- a/nixos/tests/fish.nix
+++ b/nixos/tests/fish.nix
@@ -24,6 +24,10 @@
       machine.succeed(
           "fish -ic 'echo $fish_complete_path' | grep -q '/share/fish/vendor_completions.d /etc/fish/generated_completions /root/.cache/fish/generated_completions$'"
       )
+      machine.wait_for_file("/etc/fish/nixos-env-preinit.fish")
+      machine.succeed(
+          "env -u __NIXOS_SET_ENVIRONMENT_DONE fish -lc 'set -q __NIXOS_SET_ENVIRONMENT_DONE'"
+      )
       machine.wait_for_file("/etc/fish/config.fish")
       config = machine.succeed("fish_indent -c /etc/fish/config.fish")
     '';
