From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaak: 2025.6.1 -> 2026.3.1
Date: Wed, 20 May 2026 10:22:36 +0000
Message-ID: <522200.patch.7a3062ad14ff@nixpkgs.nixlore.dev>
In-Reply-To: <522200@nixpkgs.nixlore.dev>
References: <522200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522200/commits/7a3062ad14ff15904e81c8cabde828f05323976d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaak/fix-uuid-lockfile.patch | 60 +++++++++++++++
 pkgs/by-name/ya/yaak/package.nix             | 80 +++++++++++++-------
 2 files changed, 113 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/ya/yaak/fix-uuid-lockfile.patch

diff --git a/pkgs/by-name/ya/yaak/fix-uuid-lockfile.patch b/pkgs/by-name/ya/yaak/fix-uuid-lockfile.patch
new file mode 100644
index 000000000000..f6234e284ba6
--- /dev/null
+++ b/pkgs/by-name/ya/yaak/fix-uuid-lockfile.patch
@@ -0,0 +1,60 @@
+Fix missing resolved/integrity for packages in lockfile
+
+diff --git a/package-lock.json b/package-lock.json
+--- a/package-lock.json
++++ b/package-lock.json
+@@ -15701,7 +15701,9 @@
+       "license": "MIT",
+       "dependencies": {
+         "undici-types": "~7.16.0"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/@types/node/-/node-24.10.4.tgz",
++      "integrity": "sha512-vnDVpYPMzs4wunl27jHrfmwojOGKya0xyM3sH+UE5iv5uPS6vX7UIoh6m+vQc5LGBq52HBKPIn/zcSZVzeDEZg=="
+     },
+     "plugins-external/faker": {
+       "name": "@yaak/faker",
+@@ -15986,7 +15988,9 @@
+       "license": "MIT",
+       "bin": {
+         "uuid": "dist/esm/bin/uuid"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/uuid/-/uuid-11.1.0.tgz",
++      "integrity": "sha512-0/A9rDy9P7cJ+8w1c9WD9V//9Wj15Ce2MPz8Ri6032usz+NfePxx5AcN3bN+r6ZL6jEo066/yNYB3tn4pQEx+A=="
+     },
+     "plugins/template-function-xml": {
+       "name": "@yaak/template-function-xml",
+@@ -16102,7 +16106,9 @@
+       "license": "MIT",
+       "dependencies": {
+         "undici-types": "~7.16.0"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/@types/node/-/node-24.10.4.tgz",
++      "integrity": "sha512-vnDVpYPMzs4wunl27jHrfmwojOGKya0xyM3sH+UE5iv5uPS6vX7UIoh6m+vQc5LGBq52HBKPIn/zcSZVzeDEZg=="
+     },
+     "src-web/node_modules/nanoid": {
+       "version": "5.1.6",
+@@ -16118,7 +16124,9 @@
+       },
+       "engines": {
+         "node": "^18 || >=20"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/nanoid/-/nanoid-5.1.6.tgz",
++      "integrity": "sha512-c7+7RQ+dMB5dPwwCp4ee1/iV/q2P6aK1mTZcfr1BTuVlyW9hJYiMPybJCcnBlQtuSmTIWNeazm/zqNoZSSElBg=="
+     },
+     "src-web/node_modules/uuid": {
+       "version": "11.1.0",
+@@ -16129,7 +16137,9 @@
+       "license": "MIT",
+       "bin": {
+         "uuid": "dist/esm/bin/uuid"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/uuid/-/uuid-11.1.0.tgz",
++      "integrity": "sha512-0/A9rDy9P7cJ+8w1c9WD9V//9Wj15Ce2MPz8Ri6032usz+NfePxx5AcN3bN+r6ZL6jEo066/yNYB3tn4pQEx+A=="
+     }
+   }
+ }
diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
index 61e5b734b3ab..bf26d7baf9fa 100644
--- a/pkgs/by-name/ya/yaak/package.nix
+++ b/pkgs/by-name/ya/yaak/package.nix
@@ -31,23 +31,32 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yaak";
-  version = "2025.6.1";
+  version = "2026.3.1";
 
   src = fetchFromGitHub {
     owner = "mountain-loop";
     repo = "yaak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3sEq7VpzaIMbkvHQTQLf3NRbAJjtpOJpirdcA7y2FIE=";
+    hash = "sha256-n4hWkEIlrrSognWTdFP1EbG40oTKCNs9Ht9sn12ku48=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-zz9wlJ3yQ3oTyCFrAV7vD1xENLW+vmf2Pzly4yYas/g=";
+    hash = "sha256-9yxT7FVb13myc7r2pjUz3iweC6R01QAJCyAFlLAkRe4=";
+    fetcherVersion = 2;
+    makeCacheWritable = true;
+    patches = [ ./fix-uuid-lockfile.patch ];
   };
 
-  cargoHash = "sha256-CMx7vTSGeQMXpXeH4LIOKEb29CfKXQV+r8tSYdmW5U4=";
+  cargoHash = "sha256-MDcyEUgvj/qBVBwXcdeO5s8UFhwrc//dY62fC308Iko=";
 
-  cargoRoot = "src-tauri";
+  cargoRoot = "crates-tauri/yaak-app";
+
+  depsExtraArgs = {
+    preBuild = ''
+      cp Cargo.lock ''${cargoRoot-}/Cargo.lock
+    '';
+  };
 
   nativeBuildInputs = [
     cargo-tauri.hook
@@ -87,16 +96,39 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace package.json \
       --replace-fail '"version": "0.0.0"' '"version": "${finalAttrs.version}"'
 
-    substituteInPlace src-tauri/tauri.conf.json \
+    substituteInPlace crates-tauri/yaak-app/tauri.conf.json \
       --replace-fail '"0.0.0"' '"${finalAttrs.version}"'
 
-    substituteInPlace src-tauri/tauri.commercial.conf.json \
-      --replace-fail '"createUpdaterArtifacts": "v1Compatible"' '"createUpdaterArtifacts": false' \
+    substituteInPlace crates-tauri/yaak-app/tauri.release.conf.json \
+      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false' \
       --replace-fail '"https://update.yaak.app/check/{{target}}/{{arch}}/{{current_version}}"' '"https://non.existent.domain"'
 
     substituteInPlace package.json \
-      --replace-fail '"bootstrap:vendor-node": "node scripts/vendor-node.cjs",' "" \
-      --replace-fail '"bootstrap:vendor-protoc": "node scripts/vendor-protoc.cjs",' ""
+      --replace-fail '"vendor:vendor-node": "node scripts/vendor-node.cjs"' '"vendor:vendor-node": ":"' \
+      --replace-fail '"vendor:vendor-protoc": "node scripts/vendor-protoc.cjs"' '"vendor:vendor-protoc": ":"' \
+      --replace-fail '"vendor:vendor-plugins": "node scripts/vendor-plugins.cjs"' '"vendor:vendor-plugins": ":"' \
+      --replace-fail '"bootstrap:install-wasm-pack": "node scripts/install-wasm-pack.cjs"' '"bootstrap:install-wasm-pack": ":"'
+
+    # yaakcli binary not available on aarch64-linux, replace build commands
+    find plugins plugins-external packages -name 'package.json' -exec \
+      sed -i 's|"yaakcli build"|":"|g; s|"yaakcli dev"|":"|g' {} +
+
+    # Fix lockfile to match what was cached by fetchNpmDeps
+    patch -p1 < ${./fix-uuid-lockfile.patch}
+
+    # Cargo.lock is at repo root, copy to cargoRoot so cargoSetupPostPatchHook can find it
+    cp Cargo.lock crates-tauri/yaak-app/Cargo.lock
+
+    # Create vendored plugins directory structure (vendor-plugins was skipped)
+    mkdir -p crates-tauri/yaak-app/vendored/plugins
+    for plugin in plugins/*/; do
+      name=$(basename "$plugin")
+      if [ -d "plugins-external/$name" ]; then
+        continue
+      fi
+      mkdir -p "crates-tauri/yaak-app/vendored/plugins/$name/build"
+      cp "$plugin/package.json" "crates-tauri/yaak-app/vendored/plugins/$name/"
+    done
   '';
 
   preBuild =
@@ -111,32 +143,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
         .${stdenv.hostPlatform.system};
     in
     ''
-      mkdir -p src-tauri/vendored/node
-      ln -s ${nodejs}/bin/node src-tauri/vendored/node/yaaknode-${archPlatforms}
-      mkdir -p src-tauri/vendored/protoc
-      ln -s ${protobuf}/bin/protoc src-tauri/vendored/protoc/yaakprotoc-${archPlatforms}
-      ln -s ${protobuf}/include src-tauri/vendored/protoc/include
+      mkdir -p crates-tauri/yaak-app/vendored/node
+      ln -s ${nodejs}/bin/node crates-tauri/yaak-app/vendored/node/yaaknode-${archPlatforms}
+      mkdir -p crates-tauri/yaak-app/vendored/protoc
+      ln -s ${protobuf}/bin/protoc crates-tauri/yaak-app/vendored/protoc/yaakprotoc-${archPlatforms}
+      ln -s ${protobuf}/include crates-tauri/yaak-app/vendored/protoc/include
     '';
 
   tauriBuildFlags = [
     "--config"
-    "./src-tauri/tauri.commercial.conf.json"
+    "./crates-tauri/yaak-app/tauri.release.conf.json"
   ];
 
   # Permission denied (os error 13)
-  # write to src-tauri/vendored/protoc/include
+  # write to crates-tauri/yaak-app/vendored/protoc/include
   doCheck = false;
 
-  preInstall = "pushd src-tauri";
-
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir $out/bin
-      makeWrapper $out/Applications/Yaak.app/Contents/MacOS/yaak-app $out/bin/yaak-app
-    ''
-    + ''
-      popd
-    '';
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir $out/bin
+    makeWrapper $out/Applications/Yaak.app/Contents/MacOS/yaak-app $out/bin/yaak-app
+  '';
 
   passthru.updateScript = nix-update-script { };
 
