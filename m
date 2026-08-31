From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.buildEnv: give derivation for bin dir a nicer name
Date: Mon, 31 Aug 2026 20:29:12 +0000
Message-ID: <558534.patch.e4cc69af65e8@nixpkgs.nixlore.dev>
In-Reply-To: <558534@nixpkgs.nixlore.dev>
References: <558534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558534/commits/e4cc69af65e892afcf6405cc90dc367853018a5a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier to identify what kind of thing this derivation
represents, rather than "bin".
---
 pkgs/development/interpreters/python/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index 3656e129780e..7aa8bae3cacb 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -24,7 +24,7 @@ let
   env =
     let
       paths = requiredPythonModules extraLibs ++ [
-        (runCommand "bin"
+        (runCommand "${python.name}-env-bin"
           {
             strictDeps = true;
             __structuredAttrs = true;
