From: "James" <me@jamesx86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sshd: set preferLocalBuild for check-sshd-config derivation
Date: Fri, 20 Feb 2026 19:02:09 +0000
Message-ID: <492556.patch.8374618d3289@nixpkgs.nixlore.dev>
In-Reply-To: <492556@nixpkgs.nixlore.dev>
References: <492556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492556/commits/8374618d3289235ee8e9a6b6598042fbb3e4d31a
X-GitHub-Login: James-1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

check-sshd-config validates sshd configuration specific to the target host. Like #480993 running this check on a remote builder seems semantically incorrect because it should be a local operation. The derivation runs an sshd command, which parses and checks the sshd configuration; this is inherently target host specific as it validates against the local filesystem and environment. Additionally, offloading this derivation to remote builders has been occasionally hanging my nixos-rebuild if there is a cycle between them.
---
 nixos/modules/services/networking/ssh/sshd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index b87e5ccad65f..843623fbeee3 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -858,6 +858,7 @@ in
       system.checks = [
         (pkgs.runCommand "check-sshd-config"
           {
+            preferLocalBuild = true;
             nativeBuildInputs = [ validationPackage.out ];
           }
           ''
