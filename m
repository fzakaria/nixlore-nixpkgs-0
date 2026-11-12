From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ppp: enable strictDeps
Date: Thu, 12 Nov 2026 12:41:40 +0000
Message-ID: <587177.patch.2b93935f3c91@nixpkgs.nixlore.dev>
In-Reply-To: <587177@nixpkgs.nixlore.dev>
References: <587177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587177/commits/2b93935f3c912c5fb2e2faf0f2039f5d067542f4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pp/ppp/package.nix b/pkgs/by-name/pp/ppp/package.nix
index f3d64d11b136..8532fe8ce010 100644
--- a/pkgs/by-name/pp/ppp/package.nix
+++ b/pkgs/by-name/pp/ppp/package.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     systemdLibs
   ];
 
+  strictDeps = true;
+
   postPatch = ''
     for file in $(find -name Makefile.linux); do
       substituteInPlace "$file" --replace-fail '-m 4550' '-m 550'
