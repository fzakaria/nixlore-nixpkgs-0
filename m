From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/55] python3Packages.banks: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:17 +0000
Message-ID: <582104.patch.82ee28e1c8aa@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/82ee28e1c8aa2f4d595dbe90cbc4316eb3608725
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/banks/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/banks/default.nix b/pkgs/development/python-modules/banks/default.nix
index 993a4c630749..88e68fa99d67 100644
--- a/pkgs/development/python-modules/banks/default.nix
+++ b/pkgs/development/python-modules/banks/default.nix
@@ -29,8 +29,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-+8TDRnZGPYDG0WFDVvr7Fj+JKT4+/RRjNEs+dqPHtAw=";
   };
 
-  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-
+  nativeBuildInputs = [ cacert ];
   build-system = [ hatchling ];
 
   dependencies = [
