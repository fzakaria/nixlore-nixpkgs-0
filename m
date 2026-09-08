From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nginx: let modules provide nativeBuildInputs
Date: Tue, 08 Sep 2026 12:32:41 +0000
Message-ID: <561242.patch.bf651830a9e6@nixpkgs.nixlore.dev>
In-Reply-To: <561242@nixpkgs.nixlore.dev>
References: <561242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561242/commits/bf651830a9e64bbea8b6fec1952bc800f0505cfb
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some modules run their own build system from their config script and
need build tools in the nginx build.

Assisted-by: Claude:claude-fable-5-1
---
 pkgs/servers/http/nginx/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index ee5cbca73e81..91617bc154f5 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -94,7 +94,8 @@ stdenv.mkDerivation {
     installShellFiles
     removeReferencesTo
   ]
-  ++ nativeBuildInputs;
+  ++ nativeBuildInputs
+  ++ mapModules "nativeBuildInputs";
 
   buildInputs = [
     openssl
