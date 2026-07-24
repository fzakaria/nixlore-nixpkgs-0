From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/ghostunnel-modular: disable landlock in modular service test
Date: Fri, 24 Jul 2026 16:51:47 +0000
Message-ID: <545295.patch.9a062c755599@nixpkgs.nixlore.dev>
In-Reply-To: <545295@nixpkgs.nixlore.dev>
References: <545295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545295/commits/9a062c755599029bf66f79a61be86914970db5ae
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable landlock in `ghostunnel.services.default`, as #528177 did for
`services.ghostunnel`.
Fixes a regression about this in `nixosTests.ghostunnel-modular`,
and exposes it in `pkgs.ghostunnel.passthru.tests` to prevent such
regressions in the future.

Assisted-by: claude-fable-5
---
 pkgs/by-name/gh/ghostunnel/package.nix | 1 +
 pkgs/by-name/gh/ghostunnel/service.nix | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
index 9af77d72cbd5..2370b3273198 100644
--- a/pkgs/by-name/gh/ghostunnel/package.nix
+++ b/pkgs/by-name/gh/ghostunnel/package.nix
@@ -35,6 +35,7 @@ buildGoModule rec {
   passthru.tests = {
     nixos = nixosTests.ghostunnel;
     podman = nixosTests.podman-tls-ghostunnel;
+    modular = nixosTests.ghostunnel-modular;
   };
 
   passthru.services.default = {
diff --git a/pkgs/by-name/gh/ghostunnel/service.nix b/pkgs/by-name/gh/ghostunnel/service.nix
index 52a2f4016e79..67e2ba60add4 100644
--- a/pkgs/by-name/gh/ghostunnel/service.nix
+++ b/pkgs/by-name/gh/ghostunnel/service.nix
@@ -187,6 +187,9 @@ in
     process = {
       argv = [
         (getExe cfg.package)
+        # ghostunnel's landlock rules don't like reading the CA certs from /etc
+        # because they are links to /nix/store, which isn't part of its rules
+        "--disable-landlock"
         "server"
         "--listen"
         cfg.listen
