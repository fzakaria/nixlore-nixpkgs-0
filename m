From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macaulay2: modified tests for aarch64 compatibility
Date: Fri, 15 May 2026 16:39:41 +0000
Message-ID: <520550.patch.e4afe891b855@nixpkgs.nixlore.dev>
In-Reply-To: <520550@nixpkgs.nixlore.dev>
References: <520550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520550/commits/e4afe891b85509676c1bf7fdd3fb88157fd305e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d2449a21d55ecdde6c3ae53e5fa5afb82d41656)
---
 pkgs/by-name/ma/macaulay2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
index 3c2fc2208478..861e814322ba 100644
--- a/pkgs/by-name/ma/macaulay2/package.nix
+++ b/pkgs/by-name/ma/macaulay2/package.nix
@@ -145,6 +145,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     sed -i 's/AC_SUBST(REL,.*uname -r.*)/AC_SUBST(REL,"")/' configure.ac
+    substituteInPlace Macaulay2/packages/DeterminantalRepresentations.m2 \
+      --replace-fail "eps = 1e-15" "eps = 1e-14"
   '';
 
   preConfigure = ''
