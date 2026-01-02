From: "Gaute Ravndal" <gaute.ravndal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/fish: test nixos-env-preinit.fish
Date: Fri, 02 Jan 2026 00:19:29 +0000
Message-ID: <476081.patch.a19a1fa394be@nixpkgs.nixlore.dev>
In-Reply-To: <476081@nixpkgs.nixlore.dev>
References: <476081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476081/commits/a19a1fa394bec9d6bf1de85fd5be2ec4fb89ae83
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fish 4.3.1 broke preinit, and with it `environment.variables` in a fresh
login shell.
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
