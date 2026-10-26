From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gofu: do not compile packages for tests to then not run any at all
Date: Mon, 26 Oct 2026 15:49:30 +0000
Message-ID: <579285.patch.bf3afdeaf031@nixpkgs.nixlore.dev>
In-Reply-To: <579285@nixpkgs.nixlore.dev>
References: <579285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579285/commits/bf3afdeaf0311118d4533f12c41b28f7fec1dd93
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gofu/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/gofu/package.nix b/pkgs/by-name/go/gofu/package.nix
index 3f709205e055..3d3969506d5f 100644
--- a/pkgs/by-name/go/gofu/package.nix
+++ b/pkgs/by-name/go/gofu/package.nix
@@ -19,6 +19,9 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
+  # Tests exist under internal/rtree, but not in the selected subPackages
+  doCheck = false;
+
   postInstall = ''
     ln -s $out/bin/gofu $out/bin/rtree
     ln -s $out/bin/gofu $out/bin/prettyprompt
