From: "zinzilulo" <214774502+zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] gnatprove: fix Darwin source path
Date: Thu, 09 Jul 2026 10:25:14 +0000
Message-ID: <539937.patch.b229e0e758c2@nixpkgs.nixlore.dev>
In-Reply-To: <539937@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937/commits/b229e0e758c244003378756d2408be7e97786e54
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the aarch64-darwin source directory to match the arm64-darwin
target used by nixpkgs.
---
 pkgs/development/ada-modules/gnatprove/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
index d4e39a3506d1..0f0452aeeb51 100644
--- a/pkgs/development/ada-modules/gnatprove/default.nix
+++ b/pkgs/development/ada-modules/gnatprove/default.nix
@@ -149,6 +149,8 @@ stdenv.mkDerivation {
     # gnat2why/gnat_src points to the GNAT sources
     tar xf ${gnat.cc.src} --wildcards 'gcc-*/gcc/ada'
     mv gcc-*/gcc/ada gnat2why/gnat_src
+
+    mv src/common/aarch64-darwin src/common/arm64-darwin
   '';
 
   configurePhase = ''
