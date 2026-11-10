From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] desktop-file-utils: enable strictDeps
Date: Tue, 10 Nov 2026 15:34:06 +0000
Message-ID: <586185.patch.905406c11b33@nixpkgs.nixlore.dev>
In-Reply-To: <586185@nixpkgs.nixlore.dev>
References: <586185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586185/commits/905406c11b338109e2833cba4a08c126942795db
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desktop-file-utils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/desktop-file-utils/package.nix b/pkgs/by-name/de/desktop-file-utils/package.nix
index b1dc3f5bd6c0..f560160fa609 100644
--- a/pkgs/by-name/de/desktop-file-utils/package.nix
+++ b/pkgs/by-name/de/desktop-file-utils/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     libintl
   ];
 
+  strictDeps = true;
+
   postPatch = ''
     substituteInPlace src/install.c \
       --replace \"update-desktop-database\" \"$out/bin/update-desktop-database\"
