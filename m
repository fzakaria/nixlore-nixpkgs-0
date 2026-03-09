From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Mon, 09 Mar 2026 14:36:46 +0000
Message-ID: <497181.c4024242923@nixpkgs.nixlore.dev>
In-Reply-To: <497181@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#issuecomment-4024242923
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pklCli` gradle configuration [pkl-lsp/build.gradle.kts#93](https://github.com/apple/pkl-lsp/blob/0.6.0/build.gradle.kts#L93) depends on a platform-specific `pkl-cli-{os}-{arch}`.　Since `mitmCache.updateScript` seems to only capture dependencies resolved during its run, deps.json currently only contains `pkl-cli-linux-amd64` (in my environment, linux-amd64 was removed and only aarch64-darwin was recorded). this is likely why `postInstallCheck` (`gradle test`) triggers resolution of this configuration and fails on other platforms.

Possible approaches (by Claude):
1. Add a separate Gradle configuration to fetch all platform variants — append a `pklCliAllPlatforms` configuration to build.gradle.kts that declares all 4 variants, so `mitmCache.updateScript` captures them all. Minimal change, no modification to existing build logic.
2. Patch the `pklCli` dependency to include all platforms — replace the single platform-specific dep with all 4 variants, and change `pklCli.singleFile` references to filter by current platform. No extra configuration, but requires patching 3 call sites with Nix-escaped Kotlin interpolation.
3. Use the `pkl` package from nixpkgs — provide the `pkl` binary as a build input instead of fetching from Maven. Eliminates platform-specific Maven deps entirely, but `pkl` in nixpkgs is currently at 0.29.1 while `pkl-lsp` 0.6.0 requires 0.31.0.

I've tested approach 1 on aarch64-darwin and confirmed it works (with nvim-lsp).
After applying following patch, regenerate deps.json by `nix-build -A pkl-lsp.mitmCache.updateScript && ./result`
```patch
diff --git a/pkgs/by-name/pk/pkl-lsp/package.nix b/pkgs/by-name/pk/pkl-lsp/package.nix
index 336fc951e5ac..71b357a793fa 100644
--- a/pkgs/by-name/pk/pkl-lsp/package.nix
+++ b/pkgs/by-name/pk/pkl-lsp/package.nix
@@ -59,6 +59,16 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'dependsOn(setupTreeSitterPklRepo)' "" \
       --replace-fail 'dependsOn(tasks.named("installZig"))' ""

+    # ensure all pkl-cli platform variants are cached
+    cat >> build.gradle.kts << 'GRADLE_PATCH'
+    val pklCliAllPlatforms by configurations.creating
+    dependencies {
+      for (platform in listOf("linux-amd64", "linux-aarch64", "macos-amd64", "macos-aarch64")) {
+        pklCliAllPlatforms("org.pkl-lang:pkl-cli-$platform:''${libs.versions.pkl.get()}")
+      }
+    }
+    GRADLE_PATCH
+
     mkdir -p build/repos/{tree-sitter,tree-sitter-pkl}
     cp -r $treeSitterSrc/* build/repos/tree-sitter/
     cp -r $treeSitterPklSrc/* build/repos/tree-sitter-pkl/
```
I'm not sure this is right way, but I have no good idea to fix this issue...
