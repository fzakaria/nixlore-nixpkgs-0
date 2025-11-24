From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] fstar: fix update script
Date: Mon, 24 Nov 2025 19:05:40 +0000
Message-ID: <464656.patch.52a411bf9a1b@nixpkgs.nixlore.dev>
In-Reply-To: <464656@nixpkgs.nixlore.dev>
References: <464656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464656/commits/52a411bf9a1b41090e9573b58e50ec32c061f376
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fstar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fs/fstar/package.nix b/pkgs/by-name/fs/fstar/package.nix
index 55f3433789b4..678a4109f944 100644
--- a/pkgs/by-name/fs/fstar/package.nix
+++ b/pkgs/by-name/fs/fstar/package.nix
@@ -105,7 +105,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "v(\d{4}\.\d{2}\.\d{2})$"
+        "^v([0-9]{4}\.[0-9]{2}\.[0-9]{2})$"
       ];
     };
     z3 = fstarZ3;
