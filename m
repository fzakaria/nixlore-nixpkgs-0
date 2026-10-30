From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix: Document possible choices for `nix.package`
Date: Fri, 30 Oct 2026 10:27:35 +0000
Message-ID: <580911.patch.ff16d9db8e7a@nixpkgs.nixlore.dev>
In-Reply-To: <580911@nixpkgs.nixlore.dev>
References: <580911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580911/commits/ff16d9db8e7a4928e09a2a4026d1e5f965ea9d11
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Paul J <paul@trespaul.com>
---
 nixos/modules/config/nix.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index c9407050b724..f62705add8a0 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -168,8 +168,15 @@ in
         default = pkgs.nix;
         defaultText = lib.literalExpression "pkgs.nix";
         description = ''
-          This option specifies the Nix package instance to use throughout the system.
+          This option specifies the Nix package to use throughout the system.
+          It can be used to set a specific version or alternative implementation.
         '';
+        example = [
+          "pkgs.nixVersions.git"
+          "pkgs.nixVersions.latest"
+          "pkgs.nixStatic"
+          "pkgs.lixPackageSets.git.lix"
+        ];
       };
 
       checkConfig = mkOption {
