From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Mon, 10 Aug 2026 15:14:49 +0000
Message-ID: <550774.rc3750805933@nixpkgs.nixlore.dev>
In-Reply-To: <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev> <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#discussion_r3750805933
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +    # cmake-ts downloads node headers; give it nixpkgs' instead.
> +    nodever=$(node -p process.versions.node)
> +    os=$(node -p process.platform)
> +    arch=$(node -p process.arch)
> +    mkdir -p "$HOME/.cmake-ts/node/$os/$arch/v$nodever/include"
> +    cp -r ${nodejs}/include/node "$HOME/.cmake-ts/node/$os/$arch/v$nodever/include/"
> +    export CMAKE_PREFIX_PATH="$NIXPKGS_CMAKE_PREFIX_PATH"
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin "export MACOSX_DEPLOYMENT_TARGET=10.15"}

This environment variable does not work with `cmake-ts`, but passing through the option does

To avoid running into any serialization problem, I suggest leaning on Nix to generate the JSON string:

```patch
diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
index 045239e076a7..45bfd0d14081 100644
--- a/pkgs/by-name/pr/prime-agent/package.nix
+++ b/pkgs/by-name/pr/prime-agent/package.nix
@@ -46,6 +46,22 @@ let
     url = "https://github.com/aminya/project_options/archive/refs/tags/v0.41.0.zip";
     hash = "sha256-qZusLCSdzHHQ7XN7wGcroWGyDvNVYphojbTUre0od7s=";
   };
+
+  cmakeTsOptions = builtins.toJSON {
+    "cmake-ts" = {
+      cmakeOptions = [
+        {
+          name = "FETCHCONTENT_SOURCE_DIR__PROJECT_OPTIONS";
+          value = "$ROOT$/project_options";
+        }
+      ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        {
+          name = "MACOSX_DEPLOYMENT_TARGET";
+          value = "10.15";
+        }
+      ];
+    };
+  };
 in
 buildNpmPackage (finalAttrs: {
   pname = "prime-agent";
@@ -107,7 +123,8 @@ buildNpmPackage (finalAttrs: {
     sed -i '/run_vcpkg/,/)/d' node_modules/zeromq/CMakeLists.txt
     mkdir -p node_modules/zeromq/project_options
     cp -r ${projectOptions}/. node_modules/zeromq/project_options/
-    jq '. + {"cmake-ts": {"cmakeOptions": [{"name":"FETCHCONTENT_SOURCE_DIR__PROJECT_OPTIONS","value":"$ROOT$/project_options"}]}}' \
+    ${lib.toShellVar "cmakeTsOptions" cmakeTsOptions}
+    jq --argjson opts "$cmakeTsOptions" '. + $opts' \
       node_modules/zeromq/package.json > node_modules/zeromq/package.json.tmp
     mv node_modules/zeromq/package.json.tmp node_modules/zeromq/package.json
 
@@ -118,7 +135,6 @@ buildNpmPackage (finalAttrs: {
     mkdir -p "$HOME/.cmake-ts/node/$os/$arch/v$nodever/include"
     cp -r ${nodejs}/include/node "$HOME/.cmake-ts/node/$os/$arch/v$nodever/include/"
     export CMAKE_PREFIX_PATH="$NIXPKGS_CMAKE_PREFIX_PATH"
-    ${lib.optionalString stdenv.hostPlatform.isDarwin "export MACOSX_DEPLOYMENT_TARGET=10.15"}
 
     # Drop the shipped prebuilt addons so the loader only finds our build.
     rm -rf node_modules/zeromq/build/*/
```
