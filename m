From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/55] pragtical: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:32 +0000
Message-ID: <582104.patch.22df6a656dc8@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/22df6a656dc8e7f1c6d5ddee81957cbfa9d7ff50
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pragtical/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pragtical/package.nix b/pkgs/by-name/pr/pragtical/package.nix
index 5bd74f34eabd..be6a55acf0da 100644
--- a/pkgs/by-name/pr/pragtical/package.nix
+++ b/pkgs/by-name/pr/pragtical/package.nix
@@ -35,12 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
 
+    nativeBuildInputs = [ cacert ];
+
     # also fetch required git submodules
     postFetch = ''
       cd "$out"
 
-      export NIX_SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
-
       substituteInPlace subprojects/ppm.wrap \
         --replace-fail 'revision = head' 'revision = ${finalAttrs.pluginManagerRev}'
       substituteInPlace subprojects/linenoise.wrap \
