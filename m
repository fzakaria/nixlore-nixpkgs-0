From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zerobyte: init at 0.42.0
Date: Sat, 29 Aug 2026 18:10:03 +0000
Message-ID: <557765.patch.7fde0bd50c60@nixpkgs.nixlore.dev>
In-Reply-To: <557765@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765/commits/7fde0bd50c6032554081961eabe5211f53f1c39e
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 .../ze/zerobyte/canonicalize-node-modules.ts  |  60 ++++++
 .../ze/zerobyte/normalize-bun-binaries.ts     |  67 +++++++
 pkgs/by-name/ze/zerobyte/package.nix          | 175 ++++++++++++++++++
 3 files changed, 302 insertions(+)
 create mode 100644 pkgs/by-name/ze/zerobyte/canonicalize-node-modules.ts
 create mode 100644 pkgs/by-name/ze/zerobyte/normalize-bun-binaries.ts
 create mode 100644 pkgs/by-name/ze/zerobyte/package.nix

diff --git a/pkgs/by-name/ze/zerobyte/canonicalize-node-modules.ts b/pkgs/by-name/ze/zerobyte/canonicalize-node-modules.ts
new file mode 100644
index 000000000000..da2f5fab98e4
--- /dev/null
+++ b/pkgs/by-name/ze/zerobyte/canonicalize-node-modules.ts
@@ -0,0 +1,60 @@
+import { lstat, mkdir, readdir, rm, symlink } from "fs/promises";
+import { join, relative } from "path";
+
+type Entry = {
+  dir: string;
+  version: string;
+};
+
+async function isDirectory(path: string) {
+  try {
+    return (await lstat(path)).isDirectory();
+  } catch {
+    return false;
+  }
+}
+
+const root = process.cwd();
+const bunRoot = join(root, "node_modules/.bun");
+const linkRoot = join(bunRoot, "node_modules");
+const versions = new Map<string, Entry[]>();
+
+for (const label of (await readdir(bunRoot)).sort()) {
+  const dir = join(bunRoot, label);
+  if (!(await isDirectory(dir))) continue;
+
+  const marker = label.startsWith("@") ? label.indexOf("@", 1) : label.indexOf("@");
+  if (marker <= 0) continue;
+
+  const name = label.slice(0, marker).replaceAll("+", "/");
+  const version = label.slice(marker + 1);
+  const entries = versions.get(name) ?? [];
+  entries.push({ dir, version });
+  versions.set(name, entries);
+}
+
+await rm(linkRoot, { recursive: true, force: true });
+await mkdir(linkRoot, { recursive: true });
+
+for (const [name, entries] of Array.from(versions.entries()).sort((a, b) => a[0].localeCompare(b[0]))) {
+  entries.sort((a, b) => {
+    const aValid = Bun.semver.satisfies(a.version, "x.x.x");
+    const bValid = Bun.semver.satisfies(b.version, "x.x.x");
+    if (aValid && bValid) return -Bun.semver.order(a.version, b.version);
+    if (aValid) return -1;
+    if (bValid) return 1;
+    return b.version.localeCompare(a.version);
+  });
+
+  const selected = entries[0];
+  const parts = name.split("/");
+  const leaf = parts.pop();
+  if (!selected || !leaf) continue;
+
+  const parent = join(linkRoot, ...parts);
+  const target = join(selected.dir, "node_modules", name);
+  if (!(await isDirectory(target))) continue;
+
+  await mkdir(parent, { recursive: true });
+  await symlink(relative(parent, target) || ".", join(parent, leaf));
+}
diff --git a/pkgs/by-name/ze/zerobyte/normalize-bun-binaries.ts b/pkgs/by-name/ze/zerobyte/normalize-bun-binaries.ts
new file mode 100644
index 000000000000..27dd28403724
--- /dev/null
+++ b/pkgs/by-name/ze/zerobyte/normalize-bun-binaries.ts
@@ -0,0 +1,67 @@
+import { lstat, mkdir, readdir, rm, symlink } from "fs/promises";
+import { join, relative } from "path";
+
+type PackageManifest = {
+  name?: string;
+  bin?: string | Record<string, string>;
+};
+
+async function isDirectory(path: string) {
+  try {
+    return (await lstat(path)).isDirectory();
+  } catch {
+    return false;
+  }
+}
+
+const bunRoot = join(process.cwd(), "node_modules/.bun");
+
+for (const entry of (await readdir(bunRoot)).sort()) {
+  const modulesRoot = join(bunRoot, entry, "node_modules");
+  if (!(await isDirectory(modulesRoot))) continue;
+
+  const binRoot = join(modulesRoot, ".bin");
+  await rm(binRoot, { recursive: true, force: true });
+  await mkdir(binRoot, { recursive: true });
+
+  const packageDirs: string[] = [];
+  for (const name of (await readdir(modulesRoot)).sort()) {
+    if (name === ".bin" || name === ".bun") continue;
+
+    const dir = join(modulesRoot, name);
+    if (!(await isDirectory(dir))) continue;
+
+    if (name.startsWith("@")) {
+      for (const child of (await readdir(dir)).sort()) {
+        const scopedDir = join(dir, child);
+        if (await isDirectory(scopedDir)) packageDirs.push(scopedDir);
+      }
+    } else {
+      packageDirs.push(dir);
+    }
+  }
+
+  for (const packageDir of packageDirs.sort()) {
+    const manifestFile = Bun.file(join(packageDir, "package.json"));
+    if (!(await manifestFile.exists())) continue;
+
+    const manifest = (await manifestFile.json()) as PackageManifest;
+    if (!manifest.bin) continue;
+
+    const binaries =
+      typeof manifest.bin === "string"
+        ? [[manifest.name ?? packageDir.split("/").pop(), manifest.bin]]
+        : Object.entries(manifest.bin).sort((a, b) => a[0].localeCompare(b[0]));
+
+    for (const [name, target] of binaries) {
+      if (!name || !target) continue;
+
+      const source = join(packageDir, target);
+      if (!(await Bun.file(source).exists())) continue;
+
+      const destination = join(binRoot, name.slice(name.lastIndexOf("/") + 1));
+      await rm(destination, { force: true });
+      await symlink(relative(binRoot, source) || ".", destination);
+    }
+  }
+}
diff --git a/pkgs/by-name/ze/zerobyte/package.nix b/pkgs/by-name/ze/zerobyte/package.nix
new file mode 100644
index 000000000000..6116d7728a65
--- /dev/null
+++ b/pkgs/by-name/ze/zerobyte/package.nix
@@ -0,0 +1,175 @@
+{
+  lib,
+  stdenv,
+  bun,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nix-update-script,
+  nodejs,
+  rclone,
+  restic,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  buildNodeModules =
+    finalAttrs:
+    stdenv.mkDerivation {
+      pname = "${finalAttrs.pname}-node_modules";
+      inherit (finalAttrs) version src;
+
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+        "GIT_PROXY_COMMAND"
+        "SOCKS_SERVER"
+      ];
+
+      nativeBuildInputs = [
+        bun
+        writableTmpDirAsHomeHook
+      ];
+
+      dontConfigure = true;
+
+      buildPhase = ''
+        runHook preBuild
+
+        bun install \
+          --cpu="*" \
+          --os="*" \
+          --frozen-lockfile \
+          --ignore-scripts \
+          --no-progress
+        bun --bun ${./canonicalize-node-modules.ts}
+        bun --bun ${./normalize-bun-binaries.ts}
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        cp -R ./node_modules $out/node_modules
+        # Keep workspace packages so the workspace symlinks inside
+        # node_modules keep resolving.
+        cp -R ./packages $out/packages
+
+        # Windows executables are never used on the supported platforms and
+        # can be quarantined by endpoint security software.
+        find $out -type f -name '*.exe' -delete
+
+        runHook postInstall
+      '';
+
+      # Required, otherwise the fixed-output derivation references store paths.
+      dontFixup = true;
+
+      outputHash = "sha256-4fMmwxknyj2jwDyooT3WAzHXW2J5uxi6LsHdOoFte0k=";
+      outputHashAlgo = "sha256";
+      outputHashMode = "recursive";
+    };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zerobyte";
+  version = "0.42.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "nicotsx";
+    repo = "zerobyte";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gueZUwoEetsEuAG5QXvLgUUrib79sk2azcmD0XZMhQo=";
+  };
+
+  nativeBuildInputs = [
+    bun
+    makeBinaryWrapper
+    nodejs
+    writableTmpDirAsHomeHook
+  ];
+
+  # Displayed in the web interface.
+  env = {
+    VITE_APP_VERSION = finalAttrs.version;
+    VITE_RESTIC_VERSION = restic.version;
+    VITE_RCLONE_VERSION = rclone.version;
+  };
+
+  configurePhase = ''
+    runHook preConfigure
+
+    cp -R ${finalAttrs.passthru.node_modules}/node_modules ./node_modules
+    cp -R ${finalAttrs.passthru.node_modules}/packages ./packages
+    chmod -R u+w ./node_modules ./packages
+    patchShebangs --build ./node_modules
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    bun run build
+    bun build apps/agent/src/index.ts --outfile .output/agent/index.mjs --target bun
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/zerobyte
+    cp -R .output $out/lib/zerobyte/.output
+    cp package.json $out/lib/zerobyte/package.json
+    # Database migrations, loaded by the server at startup.
+    cp -R app/drizzle $out/lib/zerobyte/migrations
+
+    makeBinaryWrapper ${lib.getExe bun} $out/bin/zerobyte \
+      --chdir "$out/lib/zerobyte" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bun
+          restic
+          rclone
+        ]
+      } \
+      --set NODE_ENV "production" \
+      --set APP_VERSION "${finalAttrs.version}" \
+      --set-default MIGRATIONS_PATH "$out/lib/zerobyte/migrations" \
+      --add-flags "$out/lib/zerobyte/.output/server/index.mjs"
+
+    install -Dm644 LICENSE $out/share/doc/zerobyte/LICENSE
+    install -Dm644 NOTICES.md $out/share/doc/zerobyte/NOTICES.md
+    cp -R LICENSES $out/share/doc/zerobyte/LICENSES
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    node_modules = buildNodeModules finalAttrs;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "node_modules"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Backup automation for self-hosters, built on top of restic";
+    homepage = "https://github.com/nicotsx/zerobyte";
+    changelog = "https://github.com/nicotsx/zerobyte/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ pbek ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    mainProgram = "zerobyte";
+  };
+})
