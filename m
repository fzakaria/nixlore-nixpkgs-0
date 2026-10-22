From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] convos: enable strictDeps
Date: Thu, 22 Oct 2026 09:45:04 +0000
Message-ID: <577262.patch.3c7ee7bc780f@nixpkgs.nixlore.dev>
In-Reply-To: <577262@nixpkgs.nixlore.dev>
References: <577262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577262/commits/3c7ee7bc780fc6721bd51d42f18394d75fea4b0f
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
