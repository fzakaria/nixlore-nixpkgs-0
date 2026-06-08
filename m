From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radvd: set sysconfdir
Date: Mon, 08 Jun 2026 09:56:49 +0000
Message-ID: <529459.patch.1037ad3cdfc7@nixpkgs.nixlore.dev>
In-Reply-To: <529459@nixpkgs.nixlore.dev>
References: <529459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529459/commits/1037ad3cdfc7da9748df0e112bf811d4e97a73cd
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now radvd will look for its configuration by default in
/etc/radvd.conf, rather than etc/radvd.conf inside its store path,
which is not editable.  Shouldn't affect the NixOS module as that
explicitly sets the path to the config file on the command line.
---
 pkgs/by-name/ra/radvd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/radvd/package.nix b/pkgs/by-name/ra/radvd/package.nix
index 020ff1bb43c9..2e124236cbea 100644
--- a/pkgs/by-name/ra/radvd/package.nix
+++ b/pkgs/by-name/ra/radvd/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     libbsd
   ];
 
+  configureFlags = [ "--sysconfdir=/etc" ];
+
   # Needed for cross-compilation
   makeFlags = [ "AR=${stdenv.cc.targetPrefix}ar" ];
 
