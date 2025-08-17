From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.zoomerjoin: fixed build
Date: Sun, 17 Aug 2025 18:44:22 +0000
Message-ID: <434526.patch.4cdebfcb419b@nixpkgs.nixlore.dev>
In-Reply-To: <434526@nixpkgs.nixlore.dev>
References: <434526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434526/commits/4cdebfcb419bdfea980b416b0afc25559b3c929a
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 724a44285919..4406d77fe25e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1976,7 +1976,7 @@ let
     });
 
     zoomerjoin = old.zoomerjoin.overrideAttrs (attrs: {
-      nativeBuildInputs = [ pkgs.cargo ] ++ attrs.nativeBuildInputs;
+      nativeBuildInputs = [ pkgs.cargo pkgs.rustc ] ++ attrs.nativeBuildInputs;
       postPatch = "patchShebangs configure";
     });
 
