From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] amazon-ssm-agent: use `util-linuxMinimal`
Date: Fri, 05 Sep 2025 05:50:11 +0000
Message-ID: <440327.patch.db63b54ce4ba@nixpkgs.nixlore.dev>
In-Reply-To: <440327@nixpkgs.nixlore.dev>
References: <440327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440327/commits/db63b54ce4ba22e54376584149ff0674f95cc5b7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-ssm-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ssm-agent/package.nix b/pkgs/by-name/am/amazon-ssm-agent/package.nix
index 50760dd8d76a..33f1e6bdf21a 100644
--- a/pkgs/by-name/am/amazon-ssm-agent/package.nix
+++ b/pkgs/by-name/am/amazon-ssm-agent/package.nix
@@ -7,7 +7,7 @@
   fetchFromGitHub,
   coreutils,
   net-tools,
-  util-linux,
+  util-linuxMinimal,
   stdenv,
   dmidecode,
   bashInteractive,
@@ -92,7 +92,7 @@ buildGoModule (finalAttrs: {
       --replace-fail '"lsb_release"' '"${fake-lsb-release}/bin/lsb_release"'
 
     substituteInPlace agent/session/shell/shell_unix.go \
-      --replace-fail '"script"' '"${util-linux}/bin/script"'
+      --replace-fail '"script"' '"${util-linuxMinimal}/bin/script"'
 
     substituteInPlace agent/rebooter/rebooter_unix.go \
       --replace-fail "/sbin/shutdown" "shutdown"
