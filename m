From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openexr: enable strictDeps
Date: Fri, 02 Oct 2026 12:33:30 +0000
Message-ID: <569427.patch.adc5bd9730d8@nixpkgs.nixlore.dev>
In-Reply-To: <569427@nixpkgs.nixlore.dev>
References: <569427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569427/commits/adc5bd9730d87cde78f30c84ee4944c8f2d09b21
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openexr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openexr/package.nix b/pkgs/by-name/op/openexr/package.nix
index d15b8e74967a..f53707abe611 100644
--- a/pkgs/by-name/op/openexr/package.nix
+++ b/pkgs/by-name/op/openexr/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation rec {
     ctestCheckHook
   ];
 
+  strictDeps = true;
+
   # Without 'sse' enforcement tests fail on i686 as due to excessive precision as:
   #   error reading back channel B pixel 21,-76 got -nan expected -nan
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isi686 "-msse2 -mfpmath=sse";
