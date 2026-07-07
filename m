From: "Kirk Sweeney" <kisw@lunar.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] proton-pass-cli: fix updateScript path
Date: Tue, 07 Jul 2026 07:50:52 +0000
Message-ID: <539184.patch.ce94c733243e@nixpkgs.nixlore.dev>
In-Reply-To: <539184@nixpkgs.nixlore.dev>
References: <539184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539184/commits/ce94c733243e8f9a58968682d8bdc7463b34ccf3
X-GitHub-Login: kirksw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
index a840d9bd3a0b..214c80451373 100644
--- a/pkgs/by-name/pr/proton-pass-cli/package.nix
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
     updateScript = writeShellScript "update-version" ''
       set -euo pipefail
-      ${lib.getExe curl} -fsSL -o pkgs/by-name/pr/proton-pass-cli/versions.json \
+      ${lib.getExe curl} -fsSL -o ${./versions.json} \
         https://proton.me/download/pass-cli/versions.json
     '';
   };
