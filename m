From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/55] parlov: use cacert setup hook
Date: Mon, 02 Nov 2026 06:19:57 +0000
Message-ID: <582104.patch.cfaf83e9c36a@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/cfaf83e9c36a23d71fe0b1d426bdc750639ce153
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parlov/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parlov/package.nix b/pkgs/by-name/pa/parlov/package.nix
index 84246ef8ca9c..915bb10aa2e3 100644
--- a/pkgs/by-name/pa/parlov/package.nix
+++ b/pkgs/by-name/pa/parlov/package.nix
@@ -24,9 +24,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  nativeCheckInputs = [ cacert ];
+
   preCheck = ''
-    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
-    export SSL_CERT_DIR=${cacert}/etc/ssl/certs
     export CLICOLOR=0
     export TERM=dumb
     export NO_COLOR=1
