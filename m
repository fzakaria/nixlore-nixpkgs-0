From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gsl: enable parallel builds
Date: Wed, 02 Dec 2026 17:57:19 +0000
Message-ID: <596730.patch.713caa463586@nixpkgs.nixlore.dev>
In-Reply-To: <596730@nixpkgs.nixlore.dev>
References: <596730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596730/commits/713caa4635860511817f45ccee2ee37a49338533
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gs/gsl/package.nix b/pkgs/by-name/gs/gsl/package.nix
index 76b78e47bc3a..be0c00c60794 100644
--- a/pkgs/by-name/gs/gsl/package.nix
+++ b/pkgs/by-name/gs/gsl/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     else
       null;
 
+  enableParallelBuilding = true;
+
   postInstall = ''
     moveToOutput bin/gsl-config "$dev"
   '';
