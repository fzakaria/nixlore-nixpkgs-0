From: "caverav" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] volatility3: fix read-only symbol/cache paths
Date: Thu, 12 Mar 2026 00:09:36 +0000
Message-ID: <499092.patch.0afb27fd7327@nixpkgs.nixlore.dev>
In-Reply-To: <499092@nixpkgs.nixlore.dev>
References: <499092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499092/commits/0afb27fd732738a31b95046513af167a52ff0690
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volatility3/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/vo/volatility3/package.nix b/pkgs/by-name/vo/volatility3/package.nix
index e66fb2cbd48d..54682212f06e 100644
--- a/pkgs/by-name/vo/volatility3/package.nix
+++ b/pkgs/by-name/vo/volatility3/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  makeWrapper,
   python3,
 }:
 
@@ -18,6 +19,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   build-system = with python3.pkgs; [ setuptools ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
   dependencies = with python3.pkgs; [
     capstone
     jsonschema
@@ -30,6 +33,18 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     export HOME=$(mktemp -d);
   '';
 
+  postFixup = ''
+    for executable in vol volshell; do
+      wrapProgram $out/bin/$executable \
+        --run 'volatility3_data_dir="''${XDG_DATA_HOME:-$HOME/.local/share}/volatility3"
+               mkdir -p "$volatility3_data_dir/symbols"' \
+        --run 'volatility3_cache_dir="''${XDG_CACHE_HOME:-$HOME/.cache}/volatility3"
+               mkdir -p "$volatility3_cache_dir"' \
+        --add-flags '--symbol-dirs "''${XDG_DATA_HOME:-$HOME/.local/share}/volatility3/symbols"' \
+        --add-flags '--cache-path "''${XDG_CACHE_HOME:-$HOME/.cache}/volatility3"'
+    done
+  '';
+
   # Project has no tests
   doCheck = false;
 
