From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: drop empty let/in stubs
Date: Fri, 23 Jan 2026 18:33:25 +0000
Message-ID: <483136.patch.8bbbba08ab51@nixpkgs.nixlore.dev>
In-Reply-To: <483136@nixpkgs.nixlore.dev>
References: <483136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483136/commits/8bbbba08ab51a2b630d1d10695479513003ff3b7
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the empty let/in blocks from the terminal-emulators
and plikd tests to comply with RFC-0166 and avoid rebuild diffs.
---
 nixos/tests/plikd.nix              | 2 --
 nixos/tests/terminal-emulators.nix | 2 --
 2 files changed, 4 deletions(-)

diff --git a/nixos/tests/plikd.nix b/nixos/tests/plikd.nix
index b21ab73f1d16..6ed7fd5130e8 100644
--- a/nixos/tests/plikd.nix
+++ b/nixos/tests/plikd.nix
@@ -7,8 +7,6 @@
 
   nodes.machine =
     { pkgs, ... }:
-    let
-    in
     {
       services.plikd.enable = true;
       environment.systemPackages = [ pkgs.plik ];
diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index b5b8b084a94b..2af1cbe518ba 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -183,8 +183,6 @@ mapAttrs (
 
     testScript =
       { nodes, ... }:
-      let
-      in
       ''
         with subtest("wait for x"):
             start_all()
