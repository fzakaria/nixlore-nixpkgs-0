From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_081/100]_lib/systems:_don=E2=80=99t_specify_`multi=5Fv7?= =?utf-8?q?=5Fdefconfig`_explicitly?=
Date: Mon, 01 Jun 2026 16:28:02 +0000
Message-ID: <526774.patch.b59952e5239c@nixpkgs.nixlore.dev>
In-Reply-To: <526774@nixpkgs.nixlore.dev>
References: <526774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526774/commits/b59952e5239ca943c2a36cd63f36eaa08f3099eb
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been the default for `defconfig` upstream since
32872c04ffd5a855c43802c5aa76c711eb021948, which is in all our
supported kernels.
---
 lib/systems/platforms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index ae78b4edc9d4..a9c70cad19f9 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -306,7 +306,7 @@ rec {
     linux-kernel = {
       name = "armv7l-hf-multiplatform";
       Major = "2.6"; # Using "2.6" enables 2.6 kernel syscalls in glibc.
-      baseConfig = "multi_v7_defconfig";
+      baseConfig = "defconfig";
       DTB = true;
       autoModules = true;
       preferBuiltin = true;
