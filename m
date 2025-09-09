From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tidgi: 0.12.1 -> 0.12.4
Date: Tue, 09 Sep 2025 16:10:34 +0000
Message-ID: <441497.patch.208c3f997650@nixpkgs.nixlore.dev>
In-Reply-To: <441497@nixpkgs.nixlore.dev>
References: <441497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441497/commits/208c3f997650e3169af514f0f689c966d933cca9
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tidgi/package.nix | 35 ++++++++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ti/tidgi/package.nix b/pkgs/by-name/ti/tidgi/package.nix
index 37e3ee4b84b9..c0e3140b7bbf 100644
--- a/pkgs/by-name/ti/tidgi/package.nix
+++ b/pkgs/by-name/ti/tidgi/package.nix
@@ -3,20 +3,24 @@
   stdenv,
   fetchurl,
   unzip,
+  writeShellScript,
+  jq,
+  ast-grep,
+  common-updater-scripts,
 }:
 stdenv.mkDerivation rec {
   pname = "tidgi";
-  version = "0.12.1";
+  version = "0.12.4";
 
   src =
     {
       x86_64-darwin = fetchurl {
-        url = "https://github.com/tiddly-gittly/TidGi-Desktop/releases/download/v${version}-update/TidGi-darwin-x64-${version}.zip";
-        hash = "sha256-XZraotf6ewsrb2LBbZTTRMrT+B52NNWsZY/Qxju8hNw=";
+        url = "https://github.com/tiddly-gittly/TidGi-Desktop/releases/download/v${version}/TidGi-darwin-x64-${version}.zip";
+        hash = "sha256-nxfnPz2oxsYUsT2Q9ADDxVq5xcJvkNDQTBX8EkGUF4g=";
       };
       aarch64-darwin = fetchurl {
-        url = "https://github.com/tiddly-gittly/TidGi-Desktop/releases/download/v${version}-update/TidGi-darwin-arm64-${version}.zip";
-        hash = "sha256-/fcMCS7k2LT0ELcrFPpiQ/WNJtxaJoYOLLhROHTgIdY=";
+        url = "https://github.com/tiddly-gittly/TidGi-Desktop/releases/download/v${version}/TidGi-darwin-arm64-${version}.zip";
+        hash = "sha256-bSJFM67+KVECUqjwu1HYipn+zOps1ahNzM721yZL52c=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
@@ -36,6 +40,27 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = writeShellScript "update-tidgi" ''
+    version=$(nix eval --raw --file . tidgi.version)
+    latestVersion=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --fail --silent https://api.github.com/repos/tiddly-gittly/TidGi-Desktop/releases/latest | ${lib.getExe jq} --raw-output .tag_name | sed 's/^v//')
+    if [[ "$latestVersion" == "$version" ]]; then
+      exit 0
+    fi
+    ${lib.getExe ast-grep} scan --inline-rules "
+    id: update-version
+    language: nix
+    rule:
+      kind: binding
+      regex: '^\s*version\s*='
+    fix: 'version = \"$latestVersion\";'
+    " --update-all $(env EDITOR=echo nix edit --file . tidgi)
+    systems=$(nix eval --json -f . tidgi.meta.platforms | ${lib.getExe jq} --raw-output '.[]')
+    for system in $systems; do
+      hash=$(nix hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw --file . tidgi.src.url --system "$system")))
+      ${lib.getExe' common-updater-scripts "update-source-version"} tidgi $latestVersion $hash --system=$system --ignore-same-version --ignore-same-hash
+    done
+  '';
+
   meta = {
     changelog = "https://github.com/tiddly-gittly/TidGi-Desktop/releases/tag/v${version}";
     description = "Customizable personal knowledge-base and blogging platform with git as backup manager";
