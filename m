From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.*: set pname
Date: Mon, 02 Feb 2026 23:47:17 +0000
Message-ID: <486425.patch.3f2f884c83a6@nixpkgs.nixlore.dev>
In-Reply-To: <486425@nixpkgs.nixlore.dev>
References: <486425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486425/commits/3f2f884c83a64ee4fe8e26b86e8cfef503c1be83
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-env.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
index de1a02ab7f70..55d96e0b4a93 100644
--- a/pkgs/development/node-packages/node-env.nix
+++ b/pkgs/development/node-packages/node-env.nix
@@ -540,7 +540,8 @@ let
     in
     stdenv.mkDerivation (
       {
-        name = "${name}${if version == null then "" else "-${version}"}";
+        pname = name;
+
         buildInputs = [
           tarWrapper
           python
