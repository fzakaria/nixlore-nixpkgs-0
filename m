From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/34] autoraise: use finalAttrs
Date: Thu, 13 Aug 2026 20:20:35 +0000
Message-ID: <552408.patch.ed8f820ad4ea@nixpkgs.nixlore.dev>
In-Reply-To: <552408@nixpkgs.nixlore.dev>
References: <552408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552408/commits/ed8f820ad4ea2ea9b1cc2648bd76b9f032de10b1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autoraise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/autoraise/package.nix b/pkgs/by-name/au/autoraise/package.nix
index d06ce96ae87c..301a65599c63 100644
--- a/pkgs/by-name/au/autoraise/package.nix
+++ b/pkgs/by-name/au/autoraise/package.nix
@@ -8,14 +8,14 @@
   enableOldActivationMethod ? false,
   enableAlternativeTaskSwitcher ? false,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "autoraise";
   version = "5.3";
 
   src = fetchFromGitHub {
     owner = "sbmpost";
     repo = "AutoRaise";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-OsvmNHpQ46+cWkR4Nz/9oIgSFSWLfCwZnAnRKRiNm5E=";
   };
 
@@ -50,4 +50,4 @@ stdenv.mkDerivation rec {
     mainProgram = "autoraise";
     platforms = lib.platforms.darwin;
   };
-}
+})
