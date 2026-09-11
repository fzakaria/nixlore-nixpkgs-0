From: "Hugo Renard" <hugo.renard@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aurral: init 2.8.0
Date: Fri, 11 Sep 2026 23:28:56 +0000
Message-ID: <562425.patch.68d803cb608d@nixpkgs.nixlore.dev>
In-Reply-To: <562425@nixpkgs.nixlore.dev>
References: <562425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562425/commits/68d803cb608dc691213e0a4b683b2a7e7e6da3a2
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 396c1a93ab05de7f828a2a2da1e4dd1e729ba63a)
---
 pkgs/by-name/au/aurral/package.json.patch |  15 +++
 pkgs/by-name/au/aurral/package.nix        | 114 ++++++++++++++++++++++
 2 files changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/au/aurral/package.json.patch
 create mode 100644 pkgs/by-name/au/aurral/package.nix

diff --git a/pkgs/by-name/au/aurral/package.json.patch b/pkgs/by-name/au/aurral/package.json.patch
new file mode 100644
index 000000000000..2ce732affad2
--- /dev/null
+++ b/pkgs/by-name/au/aurral/package.json.patch
@@ -0,0 +1,15 @@
+diff --git a/package.json b/package.json
+index 5e1328e5..0f289597 100644
+--- a/package.json
++++ b/package.json
+@@ -4,9 +4,7 @@
+   "description": "Aurral artist request manager",
+   "private": true,
+   "type": "module",
+-  "engines": {
+-    "node": "22.23.x"
+-  },
++  "files": ["backend/*", "frontend/dist/*", "lib/*"],
+   "workspaces": [
+     "backend",
+     "frontend"
diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
new file mode 100644
index 000000000000..efb66d38fc35
--- /dev/null
+++ b/pkgs/by-name/au/aurral/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  nodejs_26,
+  sqlite,
+  ffmpeg,
+  yt-dlp,
+  jemalloc,
+  runtimeShell,
+  makeFontsConf,
+  noto-fonts-color-emoji,
+  dejavu_fonts,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "aurral";
+  version = "2.8.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lklynet";
+    repo = "aurral";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ceo5CHIGa+98XFLazqmAyAV64rzDYqB0gvJ95AKwfUk=";
+  };
+
+  # Specifies files to package leveraging npm & nix hooks. Not used by upstream.
+  # Remove engine constraint not matching upstream dockerfile.
+  patches = [
+    ./package.json.patch
+  ];
+
+  npmDepsHash = "sha256-Qa/TcKzMEY/w8FWKMiHUeqVB9cMxxWtEwF30y0nndkg=";
+
+  nodejs = nodejs_26;
+
+  env.VITE_APP_VERSION = finalAttrs.version;
+
+  npmInstallFlags = [
+    "--include=optional"
+    "--include-workspace-root=false"
+  ];
+
+  npmBuildFlags = [ "--workspace=frontend" ];
+
+  npmPruneFlags = [
+    "--workspace=backend"
+    "--include=optional"
+    "--include-workspace-root=false"
+  ];
+
+  postInstall = ''
+    mkdir $out/bin
+    cat > $out/bin/aurral <<EOL
+    #!${runtimeShell} -e
+    export LD_PRELOAD=${lib.getLib jemalloc}/lib/libjemalloc.so
+    export LD_LIBRARY_PATH=${
+      lib.makeLibraryPath [
+        sqlite
+      ]
+    }
+    export PATH=${
+      lib.makeBinPath [
+        finalAttrs.nodejs
+        ffmpeg
+        yt-dlp
+      ]
+    }\''${PATH:+:}\$PATH
+    export FONTCONFIG_FILE=${
+      makeFontsConf {
+        fontDirectories = [
+          noto-fonts-color-emoji
+          dejavu_fonts
+        ];
+      }
+    }
+    export APP_VERSION=${finalAttrs.version}
+    export NODE_ENV=production
+    case "\$1" in
+        resetAdminPassword)
+        exec node $out/lib/node_modules/aurral/backend/scripts/resetAdminPassword.js "\$@"
+        ;;
+        server|"")
+        exec node $out/lib/node_modules/aurral/backend/server.js
+        ;;
+        -h|--help|*)
+        echo "Usage: (server|resetAdminPassword)"
+        echo
+        echo "We recommend using it in the service namespace. Example:"
+        echo "sudo nsenter -t \\\$(systemctl show --property MainPID --value aurral.service) -a -e -S follow -G follow aurral resetAdminPassword -g"
+        ;;
+    esac
+    EOL
+    chmod +x $out/bin/aurral
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Aurral is the Lidarr companion for self-hosted music discovery";
+    mainProgram = "aurral";
+    homepage = "https://aurral.org";
+    changelog = "https://github.com/lklynet/aurral/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.intersectLists lib.platforms.linux (lib.platforms.x86_64 ++ lib.platforms.aarch64);
+    maintainers = with lib.maintainers; [
+      hougo
+      staticdev
+    ];
+  };
+})
