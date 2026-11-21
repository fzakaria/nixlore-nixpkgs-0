From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] nixos/tests/gitea: drop second client
Date: Sat, 21 Nov 2026 21:00:36 +0000
Message-ID: <591472.patch.5fc630c40c39@nixpkgs.nixlore.dev>
In-Reply-To: <591472@nixpkgs.nixlore.dev>
References: <591472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591472/commits/5fc630c40c3934572b217835451cf12ac621fd21
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both clients where sharing the same ssh key anyhow, so we can improve eval time and reduce resource usage.

(cherry picked from commit a9af94e504ad2cf88faaa0e07e2d421f43e13c36)
---
 nixos/tests/gitea.nix | 38 +++++++++++++++-----------------------
 1 file changed, 15 insertions(+), 23 deletions(-)

diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index 1efa986a4f7e..eb6583cd0437 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -74,12 +74,7 @@ let
               };
             };
           };
-        client1 =
-          { pkgs, ... }:
-          {
-            environment.systemPackages = [ pkgs.git ];
-          };
-        client2 =
+        client =
           { pkgs, ... }:
           {
             environment.systemPackages = [ pkgs.git ];
@@ -99,17 +94,17 @@ let
 
           start_all()
 
-          client1.succeed("mkdir /tmp/repo")
-          client1.succeed("mkdir -p $HOME/.ssh")
-          client1.succeed(f"cat {PRIVK} > $HOME/.ssh/privk")
-          client1.succeed("chmod 0400 $HOME/.ssh/privk")
-          client1.succeed("git -C /tmp/repo init")
-          client1.succeed("echo hello world > /tmp/repo/testfile")
-          client1.succeed("git -C /tmp/repo add .")
-          client1.succeed("git config --global user.email test@localhost")
-          client1.succeed("git config --global user.name test")
-          client1.succeed("git -C /tmp/repo commit -m 'Initial import'")
-          client1.succeed(f"git -C /tmp/repo remote add origin {REPO}")
+          client.succeed("mkdir /tmp/repo")
+          client.succeed("mkdir -p $HOME/.ssh")
+          client.succeed(f"cat {PRIVK} > $HOME/.ssh/privk")
+          client.succeed("chmod 0400 $HOME/.ssh/privk")
+          client.succeed("git -C /tmp/repo init")
+          client.succeed("echo hello world > /tmp/repo/testfile")
+          client.succeed("git -C /tmp/repo add .")
+          client.succeed("git config --global user.email test@localhost")
+          client.succeed("git config --global user.name test")
+          client.succeed("git -C /tmp/repo commit -m 'Initial import'")
+          client.succeed(f"git -C /tmp/repo remote add origin {REPO}")
 
           server.wait_for_unit("gitea.service")
           server.wait_for_open_port(3000)
@@ -152,15 +147,12 @@ let
               + ' -d \'{"key":"${snakeOilPublicKey}","read_only":true,"title":"SSH"}\'''
           )
 
-          client1.succeed(
+          client.succeed(
               f"GIT_SSH_COMMAND='{GIT_SSH_COMMAND}' git -C /tmp/repo push origin master"
           )
 
-          client2.succeed("mkdir -p $HOME/.ssh")
-          client2.succeed(f"cat {PRIVK} > $HOME/.ssh/privk")
-          client2.succeed("chmod 0400 $HOME/.ssh/privk")
-          client2.succeed(f"GIT_SSH_COMMAND='{GIT_SSH_COMMAND}' git clone {REPO}")
-          client2.succeed('test "$(cat repo/testfile | xargs echo -n)" = "hello world"')
+          client.succeed(f"GIT_SSH_COMMAND='{GIT_SSH_COMMAND}' git clone {REPO} repo2")
+          client.succeed('test "$(cat repo2/testfile | xargs echo -n)" = "hello world"')
 
           server.wait_until_succeeds(
               'test "$(curl http://localhost:3000/api/v1/repos/test/repo/commits '
