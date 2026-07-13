From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] apparmor-utils: remove aa-teardown symlink
Date: Mon, 13 Jul 2026 22:24:51 +0000
Message-ID: <541614.patch.a95d5fd7bbe1@nixpkgs.nixlore.dev>
In-Reply-To: <541614@nixpkgs.nixlore.dev>
References: <541614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541614/commits/a95d5fd7bbe108deaee184477872015b1bb16d2e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apparmor-utils/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ap/apparmor-utils/package.nix b/pkgs/by-name/ap/apparmor-utils/package.nix
index ea1c275bdeb3..ac360b87646a 100644
--- a/pkgs/by-name/ap/apparmor-utils/package.nix
+++ b/pkgs/by-name/ap/apparmor-utils/package.nix
@@ -12,7 +12,6 @@
 
   # apparmor deps
   apparmor-parser,
-  apparmor-teardown,
 }:
 let
   inherit (python3Packages) libapparmor;
@@ -75,8 +74,6 @@ python3Packages.buildPythonApplication {
   postInstall = ''
     wrapProgram $out/bin/aa-remove-unknown \
      --prefix PATH : ${lib.makeBinPath [ gawk ]}
-
-    ln -s ${lib.getExe apparmor-teardown} $out/bin/aa-teardown
   '';
 
   meta = libapparmor.meta // {
