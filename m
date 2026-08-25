From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giflib: fix cross compilation from Darwin
Date: Tue, 25 Aug 2026 00:59:31 +0000
Message-ID: <556267.patch.2bec3e64a86e@nixpkgs.nixlore.dev>
In-Reply-To: <556267@nixpkgs.nixlore.dev>
References: <556267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556267/commits/2bec3e64a86e1ca601bef010ddff744c7c3201a0
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UNAME overrides `uname` based detection of target platform that doesn't
work when building darwin -> linux.
---
 pkgs/by-name/gi/giflib/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/giflib/package.nix b/pkgs/by-name/gi/giflib/package.nix
index 61e7d8a80f71..c984148686fb 100644
--- a/pkgs/by-name/gi/giflib/package.nix
+++ b/pkgs/by-name/gi/giflib/package.nix
@@ -48,7 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
-  ];
+  ]
+  ++ lib.optional (
+    stdenv.buildPlatform.parsed.kernel.name != stdenv.hostPlatform.parsed.kernel.name
+  ) "UNAME=${stdenv.hostPlatform.uname.system}";
 
   postPatch = ''
     # we don't want to build HTML documentation
