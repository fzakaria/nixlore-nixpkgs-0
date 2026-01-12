From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] minimal-bootstrap.bash-static: link bin/sh
Date: Mon, 12 Jan 2026 12:18:42 +0000
Message-ID: <479322.patch.9d829d6ed3e4@nixpkgs.nixlore.dev>
In-Reply-To: <479322@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322/commits/9d829d6ed3e42b0dc752217836c233283360b3d9
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix
index 38ad81155493..742379b94603 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix
@@ -72,4 +72,5 @@ bash.runCommand "${pname}-${version}"
     # Install
     make -j $NIX_BUILD_CORES install-strip
     rm $out/bin/bashbug
+    ln -s $out/bin/bash $out/bin/sh
   ''
