From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fstar: fix update script
Date: Mon, 06 Apr 2026 02:32:09 +0000
Message-ID: <507151.patch.84164a941c73@nixpkgs.nixlore.dev>
In-Reply-To: <507151@nixpkgs.nixlore.dev>
References: <507151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507151/commits/84164a941c73efb7d2d6d2b0bb1f18ac6dfd0682
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fstar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fs/fstar/package.nix b/pkgs/by-name/fs/fstar/package.nix
index d03a9c699821..5b8612c0bec1 100644
--- a/pkgs/by-name/fs/fstar/package.nix
+++ b/pkgs/by-name/fs/fstar/package.nix
@@ -105,7 +105,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "v(\\d{4}\\.\\d{2}\\.\\d{2})$"
+        "^v([0-9]{4}\\.[0-9]{2}\\.[0-9]{2})$"
       ];
     };
     z3 = fstarZ3;
