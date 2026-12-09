From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openvswitch: fix bash completion autoloading
Date: Wed, 09 Dec 2026 22:34:34 +0000
Message-ID: <600060.patch.e4ad98eaf8bd@nixpkgs.nixlore.dev>
In-Reply-To: <600060@nixpkgs.nixlore.dev>
References: <600060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600060/commits/e4ad98eaf8bdb61b042cd3606eea3a48c8650274
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol high
(cherry picked from commit 7a55e51962a831634dde4f7181a1379bcea49249)
---
 pkgs/by-name/op/openvswitch/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 0cf56e84bd81..29ed0b5e82c7 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -102,8 +102,13 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     # Install bash completions in correct location
     rm -f $out/etc/bash_completion.d/ovs-*.bash
-    installShellCompletion utilities/ovs-appctl-bashcomp.bash
-    installShellCompletion utilities/ovs-vsctl-bashcomp.bash
+    installShellCompletion --cmd ovs-appctl utilities/ovs-appctl-bashcomp.bash
+    installShellCompletion --cmd ovs-vsctl utilities/ovs-vsctl-bashcomp.bash
+
+    # These commands share the ovs-appctl completion script.
+    for command in ovs-dpctl ovs-ofctl ovsdb-tool; do
+      ln -s ovs-appctl.bash "$out/share/bash-completion/completions/$command.bash"
+    done
 
     mkdir -p $tools/{bin,share/openvswitch/scripts}
     mv $out/share/openvswitch/scripts/ovs-{check-dead-ifs,monitor-ipsec,vtep} $tools/share/openvswitch/scripts
