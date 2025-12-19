From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jrl-cmakemodules: 1.1.0 -> 1.1.2
Date: Fri, 19 Dec 2025 14:13:37 +0000
Message-ID: <472397.patch.c66d5d9896a7@nixpkgs.nixlore.dev>
In-Reply-To: <472397@nixpkgs.nixlore.dev>
References: <472397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472397/commits/c66d5d9896a75f621aadee342a56192ed8f6db22
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jrl-umi3218/jrl-cmakemodules/compare/v1.1.0...v1.1.2

Changelog: https://github.com/jrl-umi3218/jrl-cmakemodules/releases/tag/v1.1.2
---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index b3ba427511e6..2f6eea9b5bc8 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -2,31 +2,21 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   nix-update-script,
   cmake,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jrl-cmakemodules";
-  version = "1.1.0";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "jrl-umi3218";
     repo = "jrl-cmakemodules";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WQiAAexshQ4zgaBNo/CD91XV+PAeoPZatmehSA14aPM=";
+    hash = "sha256-TUewcxvBGYF3WpqkiWvZzmbyXyaM+UqzHLVsaUJdC0w=";
   };
 
-  patches = [
-    # ref. https://github.com/jrl-umi3218/jrl-cmakemodules/pull/783
-    (fetchpatch {
-      name = "fix-permissions.patch";
-      url = "https://github.com/jrl-umi3218/jrl-cmakemodules/commit/defed70c8a7c5e4bd5b26006bef26e3fb22c3b26.patch";
-      hash = "sha256-muO6DwQhNPCv6DPmnHnEHjsh/FSj0ljgNCb+ZowLRaY=";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
 
   passthru.updateScript = nix-update-script { };
