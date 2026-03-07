From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: init at 0.0.15
Date: Sat, 07 Mar 2026 07:00:02 +0000
Message-ID: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465/commits/ea6246af8f4268751fd95621d913e4f58129be4b
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../t3/t3code/canonicalize-node-modules.ts    | 106 +++++++++
 .../t3/t3code/normalize-bun-binaries.ts       | 136 +++++++++++
 pkgs/by-name/t3/t3code/package.nix            | 218 ++++++++++++++++++
 3 files changed, 460 insertions(+)
 create mode 100644 pkgs/by-name/t3/t3code/canonicalize-node-modules.ts
 create mode 100644 pkgs/by-name/t3/t3code/normalize-bun-binaries.ts
 create mode 100644 pkgs/by-name/t3/t3code/package.nix

diff --git a/pkgs/by-name/t3/t3code/canonicalize-node-modules.ts b/pkgs/by-name/t3/t3code/canonicalize-node-modules.ts
new file mode 100644
index 000000000000..89ba74e82833
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/canonicalize-node-modules.ts
@@ -0,0 +1,106 @@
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
+    const info = await lstat(path);
+    return info.isDirectory();
+  } catch {
+    return false;
+  }
+}
+
+const isValidSemver = (version: string) => Bun.semver.satisfies(version, "x.x.x");
+
+const root = process.cwd();
+const bunRoot = join(root, "node_modules/.bun");
+const linkRoot = join(bunRoot, "node_modules");
+const directories = (await readdir(bunRoot)).sort();
+
+const versions = new Map<string, Entry[]>();
+
+for (const entry of directories) {
+  const full = join(bunRoot, entry);
+  if (!(await isDirectory(full))) {
+    continue;
+  }
+
+  const parsed = parseEntry(entry);
+  if (!parsed) {
+    continue;
+  }
+
+  const list = versions.get(parsed.name) ?? [];
+  list.push({ dir: full, version: parsed.version });
+  versions.set(parsed.name, list);
+}
+
+const selections = new Map<string, Entry>();
+
+for (const [slug, list] of versions) {
+  list.sort((a, b) => {
+    const aValid = isValidSemver(a.version);
+    const bValid = isValidSemver(b.version);
+
+    if (aValid && bValid) {
+      return -Bun.semver.order(a.version, b.version);
+    }
+    if (aValid) {
+      return -1;
+    }
+    if (bValid) {
+      return 1;
+    }
+    return b.version.localeCompare(a.version);
+  });
+
+  const first = list[0];
+  if (first) {
+    selections.set(slug, first);
+  }
+}
+
+await rm(linkRoot, { recursive: true, force: true });
+await mkdir(linkRoot, { recursive: true });
+
+for (const [slug, entry] of Array.from(selections.entries()).sort((a, b) => a[0].localeCompare(b[0]))) {
+  const parts = slug.split("/");
+  const leaf = parts.pop();
+  if (!leaf) {
+    continue;
+  }
+
+  const parent = join(linkRoot, ...parts);
+  await mkdir(parent, { recursive: true });
+
+  const linkPath = join(parent, leaf);
+  const desired = join(entry.dir, "node_modules", slug);
+  if (!(await isDirectory(desired))) {
+    continue;
+  }
+
+  const relativeTarget = relative(parent, desired);
+  await rm(linkPath, { recursive: true, force: true });
+  await symlink(relativeTarget.length == 0 ? "." : relativeTarget, linkPath);
+}
+
+function parseEntry(label: string) {
+  const marker = label.startsWith("@") ? label.indexOf("@", 1) : label.indexOf("@");
+  if (marker <= 0) {
+    return null;
+  }
+
+  const name = label.slice(0, marker).replace(/\+/g, "/");
+  const version = label.slice(marker + 1);
+
+  if (!name || !version) {
+    return null;
+  }
+
+  return { name, version };
+}
diff --git a/pkgs/by-name/t3/t3code/normalize-bun-binaries.ts b/pkgs/by-name/t3/t3code/normalize-bun-binaries.ts
new file mode 100644
index 000000000000..0180c60a8b22
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/normalize-bun-binaries.ts
@@ -0,0 +1,136 @@
+import { lstat, mkdir, readdir, rm, symlink } from "fs/promises";
+import { join, relative } from "path";
+
+type PackageManifest = {
+  name?: string;
+  bin?: string | Record<string, string>;
+};
+
+const root = process.cwd();
+const bunRoot = join(root, "node_modules/.bun");
+const bunEntries = (await readdir(bunRoot)).sort();
+
+for (const entry of bunEntries) {
+  const modulesRoot = join(bunRoot, entry, "node_modules");
+  if (!(await exists(modulesRoot))) {
+    continue;
+  }
+
+  const binRoot = join(modulesRoot, ".bin");
+  await rm(binRoot, { recursive: true, force: true });
+  await mkdir(binRoot, { recursive: true });
+
+  const packageDirs = await collectPackages(modulesRoot);
+  for (const packageDir of packageDirs) {
+    const manifest = await readManifest(packageDir);
+    if (!manifest?.bin) {
+      continue;
+    }
+
+    const seen = new Set<string>();
+    if (typeof manifest.bin == "string") {
+      const fallback = manifest.name ?? packageDir.split("/").pop();
+      if (fallback) {
+        await linkBinary(binRoot, fallback, packageDir, manifest.bin, seen);
+      }
+      continue;
+    }
+
+    const entries = Object.entries(manifest.bin).sort((a, b) => a[0].localeCompare(b[0]));
+    for (const [name, target] of entries) {
+      await linkBinary(binRoot, name, packageDir, target, seen);
+    }
+  }
+}
+
+async function collectPackages(modulesRoot: string) {
+  const found: string[] = [];
+  const topLevel = (await readdir(modulesRoot)).sort();
+
+  for (const name of topLevel) {
+    if (name == ".bin" || name == ".bun") {
+      continue;
+    }
+
+    const full = join(modulesRoot, name);
+    if (!(await isDirectory(full))) {
+      continue;
+    }
+
+    if (name.startsWith("@")) {
+      const scoped = (await readdir(full)).sort();
+      for (const child of scoped) {
+        const scopedDir = join(full, child);
+        if (await isDirectory(scopedDir)) {
+          found.push(scopedDir);
+        }
+      }
+      continue;
+    }
+
+    found.push(full);
+  }
+
+  return found.sort();
+}
+
+async function readManifest(dir: string) {
+  const file = Bun.file(join(dir, "package.json"));
+  if (!(await file.exists())) {
+    return null;
+  }
+
+  return (await file.json()) as PackageManifest;
+}
+
+async function linkBinary(
+  binRoot: string,
+  name: string,
+  packageDir: string,
+  target: string,
+  seen: Set<string>,
+) {
+  if (!name || !target) {
+    return;
+  }
+
+  const normalizedName = normalizeBinName(name);
+  if (seen.has(normalizedName)) {
+    return;
+  }
+
+  const resolved = join(packageDir, target);
+  const script = Bun.file(resolved);
+  if (!(await script.exists())) {
+    return;
+  }
+
+  seen.add(normalizedName);
+  const destination = join(binRoot, normalizedName);
+  const relativeTarget = relative(binRoot, resolved);
+  await rm(destination, { force: true });
+  await symlink(relativeTarget.length == 0 ? "." : relativeTarget, destination);
+}
+
+async function exists(path: string) {
+  try {
+    await lstat(path);
+    return true;
+  } catch {
+    return false;
+  }
+}
+
+async function isDirectory(path: string) {
+  try {
+    const info = await lstat(path);
+    return info.isDirectory();
+  } catch {
+    return false;
+  }
+}
+
+function normalizeBinName(name: string) {
+  const slash = name.lastIndexOf("/");
+  return slash >= 0 ? name.slice(slash + 1) : name;
+}
diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
new file mode 100644
index 000000000000..31da3087d4ee
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -0,0 +1,218 @@
+{
+  bun,
+  copyDesktopItems,
+  cctools,
+  installShellFiles,
+  lib,
+  makeBinaryWrapper,
+  node-gyp,
+  stdenv,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+  makeDesktopItem,
+  python3,
+  writableTmpDirAsHomeHook,
+  xcbuild,
+
+  electron_40,
+  nodejs,
+}:
+
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    electron = electron_40;
+    nodeModules = stdenvNoCC.mkDerivation {
+      pname = "${finalAttrs.pname}-node_modules";
+      inherit (finalAttrs) src version strictDeps;
+
+      nativeBuildInputs = [
+        bun
+        nodejs
+        writableTmpDirAsHomeHook
+      ];
+
+      dontConfigure = true;
+      dontFixup = true;
+
+      postPatch = ''
+        for packageJson in \
+          packages/{contracts,shared}/package.json
+        do
+          substituteInPlace "$packageJson" \
+            --replace-fail '"prepare": "effect-language-service patch",' '"prepare": "true",'
+        done
+      '';
+
+      buildPhase = ''
+        runHook preBuild
+
+        bun install \
+          --cpu="*" \
+          --ignore-scripts \
+          --no-progress \
+          --frozen-lockfile \
+          --os="*"
+
+        # Bun stores one directory per resolved version under .bun/. Canonicalize
+        # those entries into a stable package-name view before vendoring them.
+        bun --bun ${./canonicalize-node-modules.ts}
+
+        # Rebuild .bin symlinks against the canonicalized .bun layout so the
+        # vendored node_modules tree keeps deterministic relative targets.
+        bun --bun ${./normalize-bun-binaries.ts}
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir --parents $out
+        cp --recursive node_modules $out
+        find apps packages -type d -name node_modules -exec cp --recursive --parents {} $out \;
+
+        runHook postInstall
+      '';
+
+      outputHash = "sha256-yrzdhw+NPYZku10piHoxMy+TUJ8MYySZorMOMOztJY4=";
+      outputHashMode = "recursive";
+    };
+  in
+  {
+    pname = "t3code";
+    version = "0.0.15";
+    strictDeps = true;
+
+    src = fetchFromGitHub {
+      owner = "pingdotgg";
+      repo = "t3code";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-HOPiA8X/FzswKGmOuYKog3YIn5iq5rJ/7kDoGhN11x0=";
+    };
+
+    postPatch = ''
+      substituteInPlace apps/web/vite.config.ts \
+        --replace-fail '  server: {' $'  server: {\n    host: "127.0.0.1",' \
+        --replace-fail 'host: "localhost"' 'host: "127.0.0.1"'
+    '';
+
+    nativeBuildInputs = [
+      bun
+      copyDesktopItems
+      installShellFiles
+      makeBinaryWrapper
+      node-gyp
+      nodejs
+      python3
+      writableTmpDirAsHomeHook
+    ]
+    ++ lib.optionals stdenv.buildPlatform.isDarwin [
+      cctools.libtool
+      xcbuild
+    ];
+
+    configurePhase = ''
+      runHook preConfigure
+
+      cp --recursive ${nodeModules}/. .
+
+      chmod --recursive u+rwX node_modules
+      patchShebangs node_modules
+
+      # Compile node-pty's native addon from the vendored bun store.
+      export npm_config_nodedir=${nodejs}
+      cd node_modules/.bun/node-pty@*/node_modules/node-pty
+      node-gyp rebuild
+      node scripts/post-install.js
+      cd -
+
+      runHook postConfigure
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+
+      for app in web server desktop; do
+        bun run --cwd apps/"$app" build
+      done
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir --parents "$out"/libexec/t3code/apps/desktop "$out"/libexec/t3code/apps/server
+      cp --recursive --no-preserve=mode node_modules "$out"/libexec/t3code
+      cp --recursive --no-preserve=mode apps/server/{node_modules,dist} "$out"/libexec/t3code/apps/server
+      cp --recursive --no-preserve=mode apps/desktop/{node_modules,dist-electron} "$out"/libexec/t3code/apps/desktop
+
+      mkdir --parents "$out"/libexec/t3code/apps/desktop/prod-resources
+      install --mode=444 assets/prod/black-universal-1024.png \
+        "$out"/libexec/t3code/apps/desktop/prod-resources/icon.png
+
+      find "$out"/libexec/t3code -xtype l -delete
+
+      makeWrapper ${lib.getExe nodejs} "$out"/bin/t3code \
+        --add-flags "$out"/libexec/t3code/apps/server/dist/index.mjs
+
+      makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop \
+        --add-flags "$out"/libexec/t3code/apps/desktop/dist-electron/main.js \
+        --inherit-argv0
+
+      mkdir --parents \
+        "$out"/share/icons/hicolor/1024x1024/apps \
+        "$out"/share/icons/hicolor/scalable/apps
+      install --mode=444 assets/prod/black-universal-1024.png \
+        "$out"/share/icons/hicolor/1024x1024/apps/t3code.png
+      install --mode=444 assets/prod/logo.svg \
+        "$out"/share/icons/hicolor/scalable/apps/t3code.svg
+
+      runHook postInstall
+    '';
+
+    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd t3code \
+        --bash <("$out"/bin/t3code --completions bash) \
+        --fish <("$out"/bin/t3code --completions fish) \
+        --zsh <("$out"/bin/t3code --completions zsh)
+    '';
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = "t3code";
+        desktopName = "T3 Code";
+        comment = finalAttrs.meta.description;
+        exec = "t3code-desktop %U";
+        terminal = false;
+        icon = "t3code";
+        startupWMClass = "T3 Code";
+        categories = [ "Development" ];
+      })
+    ];
+
+    passthru = {
+      inherit nodeModules;
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--subpackage"
+          "nodeModules"
+        ];
+      };
+    };
+
+    meta = {
+      description = "Minimal web GUI for coding agents";
+      homepage = "https://t3.codes";
+      inherit (nodejs.meta) platforms;
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        imalison
+        qweered
+      ];
+      mainProgram = "t3code-desktop";
+    };
+  }
+)
