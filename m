From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/podman: replace deprecated os.system in tls-ghostunnel
Date: Sun, 28 Jun 2026 17:01:24 +0000
Message-ID: <536367.patch.4ac95bb731f3@nixpkgs.nixlore.dev>
In-Reply-To: <536367@nixpkgs.nixlore.dev>
References: <536367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536367/commits/4ac95bb731f3e9308d388314d4d655e5f7b86a66
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the shell script ${gen-ca} doesn't have a prefix, and thus requires being
run on a shell.

(cherry picked from commit bc237fdc0acd50181a8c1d7fff897e2675a0d997)
---
 nixos/tests/podman/tls-ghostunnel.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/podman/tls-ghostunnel.nix b/nixos/tests/podman/tls-ghostunnel.nix
index 1fcfd08f0efc..027683df4b25 100644
--- a/nixos/tests/podman/tls-ghostunnel.nix
+++ b/nixos/tests/podman/tls-ghostunnel.nix
@@ -83,7 +83,7 @@ import ../make-test-python.nix (
     };
 
     testScript = ''
-      import os
+      import subprocess
       import shlex
 
 
@@ -93,7 +93,7 @@ import ../make-test-python.nix (
 
       def cmd(command):
         print(f"+{command}")
-        r = os.system(command)
+        r = subprocess.run(command, shell=True).returncode
         if r != 0:
           raise Exception(f"Command {command} failed with exit code {r}")
 
