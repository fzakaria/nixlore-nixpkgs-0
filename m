From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/55] sequoia-sq: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:03 +0000
Message-ID: <582104.patch.e8074e354a5a@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/e8074e354a5a595c7efd09ac0d6b013166c136b4
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index 80220950bbff..410d506ad036 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -41,11 +41,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nettle
   ];
 
+  nativeCheckInputs = [ cacert ];
+
   # Needed for tests to be able to create a ~/.local/share/sequoia directory
-  # Needed for avoiding "OpenSSL error" since 1.2.0
   preCheck = ''
     export HOME=$(mktemp -d)
-    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
   '';
 
   env.ASSET_OUT_DIR = "target";
