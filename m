From: "ynishinaka" <96223955+ynishinaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vagrant: use ruby_3_4
Date: Wed, 27 Aug 2025 03:46:41 +0000
Message-ID: <437374.patch.c95317c24da7@nixpkgs.nixlore.dev>
In-Reply-To: <437374@nixpkgs.nixlore.dev>
References: <437374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437374/commits/c95317c24da7a9c9dc6aea0a275cf43ac96a3ef9
X-GitHub-Login: ynishinaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vagrant/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vagrant/package.nix b/pkgs/by-name/va/vagrant/package.nix
index bdb91a248c0d..5b8ef95f743c 100644
--- a/pkgs/by-name/va/vagrant/package.nix
+++ b/pkgs/by-name/va/vagrant/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   buildRubyGem,
   bundlerEnv,
-  ruby,
+  ruby_3_4,
   libarchive,
   libguestfs,
   qemu,
@@ -20,6 +20,8 @@ let
   url = "https://github.com/hashicorp/vagrant/archive/v${version}.tar.gz";
   hash = "sha256-AVagvZKbVT4RWrCJdskhABTunRM9tBb5+jovYM/VF+0=";
 
+  ruby = ruby_3_4;
+
   deps = bundlerEnv rec {
     name = "${pname}-${version}";
     pname = "vagrant";
@@ -60,7 +62,7 @@ in
 buildRubyGem rec {
   name = "${gemName}-${version}";
   gemName = "vagrant";
-  inherit version;
+  inherit ruby version;
 
   doInstallCheck = true;
   dontBuild = false;
