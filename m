From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/40] nixos/tests/firefox_decrypt: run with nspawn
Date: Fri, 23 Oct 2026 05:35:12 +0000
Message-ID: <577672.patch.9d6b12b53129@nixpkgs.nixlore.dev>
In-Reply-To: <577672@nixpkgs.nixlore.dev>
References: <577672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577672/commits/9d6b12b53129c0d1dfe1ee6693d7ba2a5170a317
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test exercises Firefox through X11 and its profile files. With input
delivered through xdotool, it no longer depends on QEMU-specific
functionality.

Switch the machine to nspawn.

Assisted-by: Codex gpt-5.6-sol xhigh
---
 nixos/tests/firefox_decrypt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/firefox_decrypt.nix b/nixos/tests/firefox_decrypt.nix
index afc3bfaf485c..f9bea80d84f7 100644
--- a/nixos/tests/firefox_decrypt.nix
+++ b/nixos/tests/firefox_decrypt.nix
@@ -6,7 +6,7 @@
     maintainers = with lib.maintainers; [ schnusch ];
   };
 
-  nodes.machine =
+  containers.machine =
     { pkgs, ... }:
     {
       imports = [ ./common/x11.nix ];
