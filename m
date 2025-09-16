From: "Ihar Hrachyshka" <ihrachyshka@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openvswitch: don't install completions to wrong location
Date: Tue, 16 Sep 2025 16:43:08 +0000
Message-ID: <443500.patch.b97477410bc8@nixpkgs.nixlore.dev>
In-Reply-To: <443500@nixpkgs.nixlore.dev>
References: <443500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443500/commits/b97477410bc815e9cc2f2722d50a1ee21ede5666
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihrachyshka@nvidia.com>
---
 pkgs/by-name/op/openvswitch/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 927e99443f79..465312a8ab0b 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -100,6 +100,8 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   postInstall = ''
+    # Install bash completions in correct location
+    rm -f $out/etc/bash_completion.d/ovs-*.bash
     installShellCompletion --bash utilities/ovs-appctl-bashcomp.bash
     installShellCompletion --bash utilities/ovs-vsctl-bashcomp.bash
 
