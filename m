From: "Elec3137" <elec3137@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etc: echo "setting up /etc..." into stderr
Date: Tue, 10 Feb 2026 21:19:29 +0000
Message-ID: <489216.patch.3b7c539ad743@nixpkgs.nixlore.dev>
In-Reply-To: <489216@nixpkgs.nixlore.dev>
References: <489216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489216/commits/3b7c539ad7430f1ae773f023c75295fc5ee23753
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild-ng` specifically makes sure to:
"Print only the result to stdout to make it easier to script"
while this echo pollutes the output upon running `nixos-rebuild switch`.

It means to use the resulting store path from `nixos-rebuild`,
you would need to pipe it into `tail -n 1` or similar.
This commit should make that unnecessary.
---
 nixos/modules/system/etc/etc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 65d3a5192c45..ff750b9463c4 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -357,7 +357,7 @@ in
       else
         ''
           # Set up the statically computed bits of /etc.
-          echo "setting up /etc..."
+          echo "setting up /etc..." >&2
           ${pkgs.perl.withPackages (p: [ p.FileSlurp ])}/bin/perl ${./setup-etc.pl} ${etc}/etc
         '';
 
