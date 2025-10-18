From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.vscode-remote-ssh: Mark as broken
Date: Sat, 18 Oct 2025 20:15:19 +0000
Message-ID: <453313.patch.039351fe4b35@nixpkgs.nixlore.dev>
In-Reply-To: <453313@nixpkgs.nixlore.dev>
References: <453313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453313/commits/039351fe4b3532c19f00f5149f0b7531616596a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on Hydra since 2025-03.
---
 nixos/tests/vscode-remote-ssh.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/vscode-remote-ssh.nix b/nixos/tests/vscode-remote-ssh.nix
index 3ceaba967fa6..7e563820b581 100644
--- a/nixos/tests/vscode-remote-ssh.nix
+++ b/nixos/tests/vscode-remote-ssh.nix
@@ -27,6 +27,8 @@ import ./make-test-python.nix (
     meta = {
       maintainers = [ ];
       timeout = 600;
+      # https://hydra.nixos.org/build/309924543/nixlog/1
+      broken = true;
     };
 
     nodes =
