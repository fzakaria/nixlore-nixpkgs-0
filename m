From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/45] professor: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:37:06 +0000
Message-ID: <492165.patch.aa9895ef8ffd@nixpkgs.nixlore.dev>
In-Reply-To: <492165@nixpkgs.nixlore.dev>
References: <492165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492165/commits/aa9895ef8ffdcf5bfc0155f94063a29bbc3350f1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/professor/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/professor/package.nix b/pkgs/by-name/pr/professor/package.nix
index 3c9765514cb0..63221b12a055 100644
--- a/pkgs/by-name/pr/professor/package.nix
+++ b/pkgs/by-name/pr/professor/package.nix
@@ -49,8 +49,10 @@ stdenv.mkDerivation {
     yoda
   ];
 
-  CPPFLAGS = [ "-I${eigen}/include/eigen3" ];
-  PREFIX = placeholder "out";
+  env = {
+    CPPFLAGS = toString [ "-I${eigen}/include/eigen3" ];
+    PREFIX = placeholder "out";
+  };
 
   postInstall = ''
     for prog in "$out"/bin/*; do
