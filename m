From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] minimal-bootstrap.binutils-static: fix build for gcc 16 + glibc
Date: Sat, 28 Nov 2026 08:30:04 +0000
Message-ID: <594495.patch.3b0140ce5748@nixpkgs.nixlore.dev>
In-Reply-To: <594495@nixpkgs.nixlore.dev>
References: <594495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594495/commits/3b0140ce5748c124cae2b63534aeb450ca4cd2ec
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When linked against glibc 2.44 on GCC 16, binutils can generate errors
relating to discarded const qualifiers.

Currently minimal-bootstrap doesn't build binutils in this
configuration, but it will be needed for a glibc-native binutils.
---
 pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
index ffbeba523e76..8d3075664a8c 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
@@ -74,7 +74,8 @@ let
     # unused in the bootstrap path and removed from the output
     "--disable-libctf"
     "--disable-plugins"
-  ];
+  ]
+  ++ lib.optional hostPlatform.isGnu "CFLAGS=\"-Wno-discarded-qualifiers -g -O2\"";
 in
 bash.runCommand "${pname}-${version}"
   {
