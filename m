From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/48] lxcfs: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:27 +0000
Message-ID: <573073.patch.877fbf91b902@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/877fbf91b902311437be504a214c295b0d6799a5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxcfs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lx/lxcfs/package.nix b/pkgs/by-name/lx/lxcfs/package.nix
index 5f7a2236c9eb..4951160eac4a 100644
--- a/pkgs/by-name/lx/lxcfs/package.nix
+++ b/pkgs/by-name/lx/lxcfs/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     help2man
     makeWrapper
     ninja
-    (python3.pythonOnBuildForHost.withPackages (p: [ p.jinja2 ]))
+    (python3.withPackages (p: [ p.jinja2 ]))
     pkg-config
   ];
   buildInputs = [ fuse3 ];
