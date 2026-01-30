From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] gemini-cli: fix build on darwin
Date: Fri, 30 Jan 2026 17:09:21 +0000
Message-ID: <485405.patch.af6b29432a28@nixpkgs.nixlore.dev>
In-Reply-To: <485405@nixpkgs.nixlore.dev>
References: <485405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485405/commits/af6b29432a28bdad2334bdd2e278ac00aef489aa
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4e3cda28d16720a59e6bb2f3a06ba407010ff208)
---
 pkgs/by-name/ge/gemini-cli/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 589b16e92622..c41366b22c02 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -27,6 +27,8 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-4peAAxCws5IjWaiNwkRBiaL+n1fE+zsK0qbk1owueeY=";
 
+  dontPatchElf = stdenv.isDarwin;
+
   nativeBuildInputs = [
     jq
     pkg-config
@@ -80,6 +82,9 @@ buildNpmPackage (finalAttrs: {
 
     # Remove python files to prevent python from getting into the closure
     find node_modules -name "*.py" -delete
+    # keytar/build has gyp-mac-tool with a Python shebang that gets patched,
+    # creating a python3 reference in the closure
+    rm -rf node_modules/keytar/build
 
     cp -r node_modules $out/share/gemini-cli/
 
