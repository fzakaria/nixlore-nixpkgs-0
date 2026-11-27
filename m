From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unison-fsmonitor: use finalAttrs
Date: Fri, 27 Nov 2026 15:35:02 +0000
Message-ID: <594231.patch.26c46fc47ac4@nixpkgs.nixlore.dev>
In-Reply-To: <594231@nixpkgs.nixlore.dev>
References: <594231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594231/commits/26c46fc47ac4c8165da06a822880b17e9b521296
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unison-fsmonitor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unison-fsmonitor/package.nix b/pkgs/by-name/un/unison-fsmonitor/package.nix
index 1ce0f717a6aa..04cf9d1e865f 100644
--- a/pkgs/by-name/un/unison-fsmonitor/package.nix
+++ b/pkgs/by-name/un/unison-fsmonitor/package.nix
@@ -4,14 +4,14 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "unison-fsmonitor";
   version = "0.3.9";
 
   src = fetchFromGitHub {
     owner = "autozimu";
     repo = "unison-fsmonitor";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-hMrfEKW4klzHF89UGI4NUwXE6/Yk/wsUXUxe7ZPy/b8=";
   };
 
@@ -30,4 +30,4 @@ rustPlatform.buildRustPackage rec {
     platforms = lib.platforms.darwin;
     mainProgram = "unison-fsmonitor";
   };
-}
+})
