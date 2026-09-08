From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] oneuptime-probe: init at 14.0.28
Date: Tue, 08 Sep 2026 14:27:36 +0000
Message-ID: <561283.patch.652896a47f36@nixpkgs.nixlore.dev>
In-Reply-To: <561283@nixpkgs.nixlore.dev>
References: <561283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561283/commits/652896a47f36abd381f91bfaa4b33e12c2094712
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneuptime-probe/package.nix | 108 ++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/on/oneuptime-probe/package.nix

diff --git a/pkgs/by-name/on/oneuptime-probe/package.nix b/pkgs/by-name/on/oneuptime-probe/package.nix
new file mode 100644
index 000000000000..4e0669b01fb0
--- /dev/null
+++ b/pkgs/by-name/on/oneuptime-probe/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  buildNpmPackage,
+  dnsutils,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  iputils,
+  makeWrapper,
+  nodejs_26,
+  playwright-driver,
+  playwright-test,
+  traceroute,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "oneuptime-probe";
+  version = "14.0.28";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OneUptime";
+    repo = "oneuptime";
+    tag = finalAttrs.version;
+    hash = "sha256-WeW9HxGNyR+Zh6M6e2lPgwHqHAjovxDROVsvYyEiY+s=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/Probe";
+
+  nodejs = nodejs_26;
+
+  npmDepsHash = "sha256-QgupRFCaBTwax7EPV1GWWhauhu/eFZw5xhStk4d4tN4=";
+
+  # The one optional dependency is msnodesqlv8, a native driver needing unixODBC.
+  npmFlags = [ "--omit=optional" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # unpackPhase only makes sourceRoot writable, and Common sits outside it.
+  postPatch = ''
+    chmod -R u+w ..
+  '';
+
+  # Probe depends on Common as `file:../Common`, so npm symlinks it rather than
+  # installing it. Common still needs the optional dependencies Probe omits.
+  preBuild = ''
+    (
+      cd ../Common
+      export npmDeps=${
+        fetchNpmDeps {
+          name = "oneuptime-common-npm-deps-${finalAttrs.version}";
+          src = "${finalAttrs.src}/packages/Common";
+          hash = "sha256-4Wew9NXz1ieeyKWDEQrxIr0aNP8n2TtPB5ynIiuy+Po=";
+        }
+      }
+      npmFlags=()
+      npmConfigHook
+    )
+  '';
+
+  dontNpmBuild = true;
+
+  # NPM's playwright fetches browsers from a postinstall the sandbox blocks. Replace it with nixpkgs's own
+  postBuild = ''
+    for pkg in playwright playwright-core; do
+      rm -rf node_modules/$pkg
+      cp -r --no-preserve=mode ${playwright-test}/lib/node_modules/$pkg node_modules/$pkg
+    done
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d $out/lib/oneuptime
+    cp -a ../Common $out/lib/oneuptime/Common
+    cp -a . $out/lib/oneuptime/Probe
+
+    makeWrapper ${lib.getExe nodejs_26} $out/bin/oneuptime-probe \
+      --chdir $out/lib/oneuptime/Probe \
+      --add-flags "--no-node-snapshot --require ts-node/register $out/lib/oneuptime/Probe/Index.ts" \
+      --set TS_NODE_TRANSPILE_ONLY 1 \
+      --set APP_VERSION ${finalAttrs.version} \
+      --set PLAYWRIGHT_BROWSERS_PATH ${
+        # Synthetic monitoring doesn't use webkit and disabling reclaims 1GB
+        playwright-driver.browsers.override { withWebkit = false; }
+      } \
+      --prefix PATH : ${
+        # Monitors shell out to these for networking checks
+        lib.makeBinPath [
+          dnsutils
+          iputils
+          traceroute
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "OneUptime monitoring probe";
+    homepage = "https://github.com/OneUptime/oneuptime";
+    changelog = "https://github.com/OneUptime/oneuptime/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "oneuptime-probe";
+    platforms = lib.platforms.linux;
+  };
+})
