From: "Wulpey" <wulpine@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audible-cli: fix version regex in updateScript
Date: Sat, 19 Jul 2025 18:22:35 +0000
Message-ID: <426725.patch.392fbe095d22@nixpkgs.nixlore.dev>
In-Reply-To: <426725@nixpkgs.nixlore.dev>
References: <426725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426725/commits/392fbe095d22b905dca15cc1a09ec94d9e867082
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audible-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audible-cli/package.nix b/pkgs/by-name/au/audible-cli/package.nix
index eee162793aac..a62119da1ba1 100644
--- a/pkgs/by-name/au/audible-cli/package.nix
+++ b/pkgs/by-name/au/audible-cli/package.nix
@@ -64,7 +64,7 @@ python3Packages.buildPythonApplication rec {
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "[0-9.]+"
+      "v([0-9.]+)"
     ];
   };
 
