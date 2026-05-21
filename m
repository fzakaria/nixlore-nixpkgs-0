From: "Burfeind, Jan-Niklas" <jan-niklas.burfeind@sennheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openocd: enable strictDeps and structured attrs
Date: Thu, 21 May 2026 13:32:07 +0000
Message-ID: <522658.patch.5b265d330a1b@nixpkgs.nixlore.dev>
In-Reply-To: <522658@nixpkgs.nixlore.dev>
References: <522658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522658/commits/5b265d330a1bc243d4db618080dc263d639feb3c
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

which affects openocd-rp2040 as well.
---
 pkgs/by-name/op/openocd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openocd/package.nix b/pkgs/by-name/op/openocd/package.nix
index 037a233c1e85..e8fdd29854b7 100644
--- a/pkgs/by-name/op/openocd/package.nix
+++ b/pkgs/by-name/op/openocd/package.nix
@@ -82,6 +82,9 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s "$rules" "$out/etc/udev/rules.d/"
   '';
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   meta = {
     description = "Free and Open On-Chip Debugging, In-System Programming and Boundary-Scan Testing";
     mainProgram = "openocd";
