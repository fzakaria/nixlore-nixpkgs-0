From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/55] python3Packages.scippneutron: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:35 +0000
Message-ID: <582104.patch.df0935352fc1@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/df0935352fc1bcb49a5c7c34fb0c06daa607eac7
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scippneutron/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scippneutron/default.nix b/pkgs/development/python-modules/scippneutron/default.nix
index a225cf80ef11..f0a242a50a3d 100644
--- a/pkgs/development/python-modules/scippneutron/default.nix
+++ b/pkgs/development/python-modules/scippneutron/default.nix
@@ -94,6 +94,7 @@ buildPythonPackage (finalAttrs: {
         strictDeps = true;
         __structuredAttrs = true;
         nativeBuildInputs = [
+          cacert
           curl
         ];
         configurePhase = ''
@@ -109,7 +110,6 @@ buildPythonPackage (finalAttrs: {
               --cookie-jar cookies
               --user-agent "curl/$curlVersion Nixpkgs"
           )
-          export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
           mkdir -p $out/${_version}
         '';
         buildPhase =
