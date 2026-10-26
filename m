From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/41] convos: enable strictDeps
Date: Mon, 26 Oct 2026 11:58:37 +0000
Message-ID: <579193.patch.94ac8c74270a@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/94ac8c74270a04dcde002e4e50c733b9de1466c4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convos/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/convos/package.nix b/pkgs/by-name/co/convos/package.nix
index 1923672f7aec..56a0ada73275 100644
--- a/pkgs/by-name/co/convos/package.nix
+++ b/pkgs/by-name/co/convos/package.nix
@@ -50,7 +50,9 @@ perlPackages.buildPerlPackage rec {
 
   propagatedBuildInputs = [ openssl ];
 
-  nativeCheckInputs = with perlPackages; [ TestDeep ];
+  nativeCheckInputs = [ openssl ] ++ (with perlPackages; [ TestDeep ]);
+
+  strictDeps = true;
 
   postPatch = ''
     patchShebangs script/convos
