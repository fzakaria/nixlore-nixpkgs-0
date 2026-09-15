From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fstrm: enable strictDeps
Date: Tue, 15 Sep 2026 00:08:45 +0000
Message-ID: <563380.patch.16b914ba506a@nixpkgs.nixlore.dev>
In-Reply-To: <563380@nixpkgs.nixlore.dev>
References: <563380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563380/commits/16b914ba506a47bda099a6858563cc9ea8cbb686
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fstrm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fs/fstrm/package.nix b/pkgs/by-name/fs/fstrm/package.nix
index b23fc9136cf8..18dd49a347b6 100644
--- a/pkgs/by-name/fs/fstrm/package.nix
+++ b/pkgs/by-name/fs/fstrm/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ];
 
+  strictDeps = true;
+
   preBuild = ''
     NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -L${openssl}/lib"
   '';
