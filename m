From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rke2: add missing binaries to killall wrapper
Date: Wed, 18 Nov 2026 09:38:52 +0000
Message-ID: <589851.patch.07cb3a503e53@nixpkgs.nixlore.dev>
In-Reply-To: <589851@nixpkgs.nixlore.dev>
References: <589851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589851/commits/07cb3a503e5365bf86a72f2d2a969d38fe28e2bd
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Part of 2c0020c88b04 (rke2_1_37: init at 1.37.1+rke2r1) in unstable
---
 pkgs/applications/networking/cluster/rke2/builder.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index c7d65fac7374..e3fd56d9c2ff 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -41,6 +41,8 @@ lib:
   systemd,
   gnugrep,
   gnused,
+  nftables,
+  gawk,
 
   # Testing dependencies
   nixosTests,
@@ -128,6 +130,8 @@ buildGoModule (finalAttrs: {
           systemd
           gnugrep
           gnused
+          nftables
+          gawk
         ]
       } \
       --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
