From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fishPlugins: move to new package set location
Date: Thu, 22 Jan 2026 04:26:39 +0000
Message-ID: <482538.patch.27178b2e7f17@nixpkgs.nixlore.dev>
In-Reply-To: <482538@nixpkgs.nixlore.dev>
References: <482538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482538/commits/27178b2e7f174cdea53e67001878e5ab0429a120
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/sets/fishPlugins/aliases.nix             |   3 +
 pkgs/sets/fishPlugins/by-name/README.md       |   1 +
 pkgs/sets/fishPlugins/functions.nix           |   3 +
 .../fishPlugins/functions/buildFishPlugin.nix |  81 ++++++++++++++
 pkgs/sets/fishPlugins/manual-packages.nix     |  86 +++++++++++++++
 pkgs/sets/fishPlugins/non-by-name/ai.nix      |  23 ++++
 .../fishPlugins/non-by-name/async-prompt.nix  |  26 +++++
 .../sets/fishPlugins/non-by-name/autopair.nix |  26 +++++
 pkgs/sets/fishPlugins/non-by-name/aws.nix     |  23 ++++
 .../fishPlugins/non-by-name/bang-bang.nix     |  23 ++++
 pkgs/sets/fishPlugins/non-by-name/bass.nix    |  34 ++++++
 .../fishPlugins/non-by-name/bobthefish.nix    |  26 +++++
 .../fishPlugins/non-by-name/bobthefisher.nix  |  23 ++++
 .../fishPlugins/non-by-name/clownfish.nix     |  24 +++++
 .../non-by-name/colored-man-pages.nix         |  24 +++++
 pkgs/sets/fishPlugins/non-by-name/done.nix    |  39 +++++++
 .../non-by-name/exercism-cli-fish-wrapper.nix |  26 +++++
 pkgs/sets/fishPlugins/non-by-name/fifc.nix    |  23 ++++
 pkgs/sets/fishPlugins/non-by-name/fish-bd.nix |  26 +++++
 .../non-by-name/fish-you-should-use.nix       |  26 +++++
 .../sets/fishPlugins/non-by-name/fishbang.nix |  24 +++++
 .../sets/fishPlugins/non-by-name/fishtape.nix |  35 ++++++
 .../fishPlugins/non-by-name/fishtape_3.nix    |  28 +++++
 .../non-by-name/foreign-env/default.nix       |  33 ++++++
 pkgs/sets/fishPlugins/non-by-name/forgit.nix  |  32 ++++++
 .../sets/fishPlugins/non-by-name/fzf-fish.nix |  71 ++++++++++++
 pkgs/sets/fishPlugins/non-by-name/fzf.nix     |  23 ++++
 .../sets/fishPlugins/non-by-name/git-abbr.nix |  23 ++++
 .../non-by-name/github-copilot-cli-fish.nix   |  23 ++++
 pkgs/sets/fishPlugins/non-by-name/grc.nix     |  29 +++++
 pkgs/sets/fishPlugins/non-by-name/gruvbox.nix |  21 ++++
 .../non-by-name/humantime-fish.nix            |  29 +++++
 pkgs/sets/fishPlugins/non-by-name/hydro.nix   |  27 +++++
 pkgs/sets/fishPlugins/non-by-name/macos.nix   |  27 +++++
 pkgs/sets/fishPlugins/non-by-name/nvm.nix     |  24 +++++
 pkgs/sets/fishPlugins/non-by-name/pisces.nix  |  23 ++++
 .../fishPlugins/non-by-name/plugin-git.nix    |  27 +++++
 .../fishPlugins/non-by-name/plugin-sudope.nix |  26 +++++
 pkgs/sets/fishPlugins/non-by-name/puffer.nix  |  23 ++++
 pkgs/sets/fishPlugins/non-by-name/pure.nix    |  37 +++++++
 .../non-by-name/sdkman-for-fish.nix           |  23 ++++
 pkgs/sets/fishPlugins/non-by-name/spark.nix   |  26 +++++
 pkgs/sets/fishPlugins/non-by-name/sponge.nix  |  23 ++++
 pkgs/sets/fishPlugins/non-by-name/tide.nix    |  30 ++++++
 .../non-by-name/transient-fish.nix            |  23 ++++
 .../fishPlugins/non-by-name/wakatime-fish.nix |  30 ++++++
 pkgs/sets/fishPlugins/non-by-name/z.nix       |  23 ++++
 pkgs/shells/fish/plugins/ai.nix               |  23 ----
 pkgs/shells/fish/plugins/async-prompt.nix     |  26 -----
 pkgs/shells/fish/plugins/autopair.nix         |  26 -----
 pkgs/shells/fish/plugins/aws.nix              |  23 ----
 pkgs/shells/fish/plugins/bang-bang.nix        |  23 ----
 pkgs/shells/fish/plugins/bass.nix             |  34 ------
 pkgs/shells/fish/plugins/bobthefish.nix       |  26 -----
 pkgs/shells/fish/plugins/bobthefisher.nix     |  23 ----
 .../shells/fish/plugins/build-fish-plugin.nix |  81 --------------
 pkgs/shells/fish/plugins/clownfish.nix        |  24 -----
 .../shells/fish/plugins/colored-man-pages.nix |  24 -----
 pkgs/shells/fish/plugins/default.nix          | 101 ------------------
 pkgs/shells/fish/plugins/done.nix             |  39 -------
 .../plugins/exercism-cli-fish-wrapper.nix     |  26 -----
 pkgs/shells/fish/plugins/fifc.nix             |  23 ----
 pkgs/shells/fish/plugins/fish-bd.nix          |  26 -----
 .../fish/plugins/fish-you-should-use.nix      |  26 -----
 pkgs/shells/fish/plugins/fishbang.nix         |  24 -----
 pkgs/shells/fish/plugins/fishtape.nix         |  35 ------
 pkgs/shells/fish/plugins/fishtape_3.nix       |  28 -----
 .../fish/plugins/foreign-env/default.nix      |  33 ------
 pkgs/shells/fish/plugins/forgit.nix           |  32 ------
 pkgs/shells/fish/plugins/fzf-fish.nix         |  71 ------------
 pkgs/shells/fish/plugins/fzf.nix              |  23 ----
 pkgs/shells/fish/plugins/git-abbr.nix         |  23 ----
 .../fish/plugins/github-copilot-cli-fish.nix  |  23 ----
 pkgs/shells/fish/plugins/grc.nix              |  29 -----
 pkgs/shells/fish/plugins/gruvbox.nix          |  21 ----
 pkgs/shells/fish/plugins/humantime-fish.nix   |  29 -----
 pkgs/shells/fish/plugins/hydro.nix            |  27 -----
 pkgs/shells/fish/plugins/macos.nix            |  27 -----
 pkgs/shells/fish/plugins/nvm.nix              |  24 -----
 pkgs/shells/fish/plugins/pisces.nix           |  23 ----
 pkgs/shells/fish/plugins/plugin-git.nix       |  27 -----
 pkgs/shells/fish/plugins/plugin-sudope.nix    |  26 -----
 pkgs/shells/fish/plugins/puffer.nix           |  23 ----
 pkgs/shells/fish/plugins/pure.nix             |  37 -------
 pkgs/shells/fish/plugins/sdkman-for-fish.nix  |  23 ----
 pkgs/shells/fish/plugins/spark.nix            |  26 -----
 pkgs/shells/fish/plugins/sponge.nix           |  23 ----
 pkgs/shells/fish/plugins/tide.nix             |  30 ------
 pkgs/shells/fish/plugins/transient-fish.nix   |  23 ----
 pkgs/shells/fish/plugins/wakatime-fish.nix    |  30 ------
 pkgs/shells/fish/plugins/z.nix                |  23 ----
 pkgs/top-level/all-packages.nix               |   2 -
 92 files changed, 1329 insertions(+), 1339 deletions(-)
 create mode 100644 pkgs/sets/fishPlugins/aliases.nix
 create mode 100644 pkgs/sets/fishPlugins/by-name/README.md
 create mode 100644 pkgs/sets/fishPlugins/functions.nix
 create mode 100644 pkgs/sets/fishPlugins/functions/buildFishPlugin.nix
 create mode 100644 pkgs/sets/fishPlugins/manual-packages.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/ai.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/async-prompt.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/autopair.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/aws.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/bang-bang.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/bass.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/bobthefish.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/bobthefisher.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/clownfish.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/colored-man-pages.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/done.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/exercism-cli-fish-wrapper.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/fifc.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/fish-bd.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/fish-you-should-use.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/fishbang.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/fishtape.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/fishtape_3.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/foreign-env/default.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/forgit.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/fzf-fish.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/fzf.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/git-abbr.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/github-copilot-cli-fish.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/grc.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/gruvbox.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/humantime-fish.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/hydro.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/macos.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/nvm.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/pisces.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/plugin-git.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/plugin-sudope.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/puffer.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/pure.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/sdkman-for-fish.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/spark.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/sponge.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/tide.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/transient-fish.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/wakatime-fish.nix
 create mode 100644 pkgs/sets/fishPlugins/non-by-name/z.nix
 delete mode 100644 pkgs/shells/fish/plugins/ai.nix
 delete mode 100644 pkgs/shells/fish/plugins/async-prompt.nix
 delete mode 100644 pkgs/shells/fish/plugins/autopair.nix
 delete mode 100644 pkgs/shells/fish/plugins/aws.nix
 delete mode 100644 pkgs/shells/fish/plugins/bang-bang.nix
 delete mode 100644 pkgs/shells/fish/plugins/bass.nix
 delete mode 100644 pkgs/shells/fish/plugins/bobthefish.nix
 delete mode 100644 pkgs/shells/fish/plugins/bobthefisher.nix
 delete mode 100644 pkgs/shells/fish/plugins/build-fish-plugin.nix
 delete mode 100644 pkgs/shells/fish/plugins/clownfish.nix
 delete mode 100644 pkgs/shells/fish/plugins/colored-man-pages.nix
 delete mode 100644 pkgs/shells/fish/plugins/default.nix
 delete mode 100644 pkgs/shells/fish/plugins/done.nix
 delete mode 100644 pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix
 delete mode 100644 pkgs/shells/fish/plugins/fifc.nix
 delete mode 100644 pkgs/shells/fish/plugins/fish-bd.nix
 delete mode 100644 pkgs/shells/fish/plugins/fish-you-should-use.nix
 delete mode 100644 pkgs/shells/fish/plugins/fishbang.nix
 delete mode 100644 pkgs/shells/fish/plugins/fishtape.nix
 delete mode 100644 pkgs/shells/fish/plugins/fishtape_3.nix
 delete mode 100644 pkgs/shells/fish/plugins/foreign-env/default.nix
 delete mode 100644 pkgs/shells/fish/plugins/forgit.nix
 delete mode 100644 pkgs/shells/fish/plugins/fzf-fish.nix
 delete mode 100644 pkgs/shells/fish/plugins/fzf.nix
 delete mode 100644 pkgs/shells/fish/plugins/git-abbr.nix
 delete mode 100644 pkgs/shells/fish/plugins/github-copilot-cli-fish.nix
 delete mode 100644 pkgs/shells/fish/plugins/grc.nix
 delete mode 100644 pkgs/shells/fish/plugins/gruvbox.nix
 delete mode 100644 pkgs/shells/fish/plugins/humantime-fish.nix
 delete mode 100644 pkgs/shells/fish/plugins/hydro.nix
 delete mode 100644 pkgs/shells/fish/plugins/macos.nix
 delete mode 100644 pkgs/shells/fish/plugins/nvm.nix
 delete mode 100644 pkgs/shells/fish/plugins/pisces.nix
 delete mode 100644 pkgs/shells/fish/plugins/plugin-git.nix
 delete mode 100644 pkgs/shells/fish/plugins/plugin-sudope.nix
 delete mode 100644 pkgs/shells/fish/plugins/puffer.nix
 delete mode 100644 pkgs/shells/fish/plugins/pure.nix
 delete mode 100644 pkgs/shells/fish/plugins/sdkman-for-fish.nix
 delete mode 100644 pkgs/shells/fish/plugins/spark.nix
 delete mode 100644 pkgs/shells/fish/plugins/sponge.nix
 delete mode 100644 pkgs/shells/fish/plugins/tide.nix
 delete mode 100644 pkgs/shells/fish/plugins/transient-fish.nix
 delete mode 100644 pkgs/shells/fish/plugins/wakatime-fish.nix
 delete mode 100644 pkgs/shells/fish/plugins/z.nix

diff --git a/pkgs/sets/fishPlugins/aliases.nix b/pkgs/sets/fishPlugins/aliases.nix
new file mode 100644
index 000000000000..4783da682b14
--- /dev/null
+++ b/pkgs/sets/fishPlugins/aliases.nix
@@ -0,0 +1,3 @@
+self: super: {
+  autopair-fish = self.autopair; # Added 2023-03-10
+}
diff --git a/pkgs/sets/fishPlugins/by-name/README.md b/pkgs/sets/fishPlugins/by-name/README.md
new file mode 100644
index 000000000000..b57689433c52
--- /dev/null
+++ b/pkgs/sets/fishPlugins/by-name/README.md
@@ -0,0 +1 @@
+placeholder readme to prevent deletion of the by-name directory
diff --git a/pkgs/sets/fishPlugins/functions.nix b/pkgs/sets/fishPlugins/functions.nix
new file mode 100644
index 000000000000..2df1d8e75fbb
--- /dev/null
+++ b/pkgs/sets/fishPlugins/functions.nix
@@ -0,0 +1,3 @@
+self: super: {
+  buildFishPlugin = self.callPackage ./functions/buildFishPlugin.nix { };
+}
diff --git a/pkgs/sets/fishPlugins/functions/buildFishPlugin.nix b/pkgs/sets/fishPlugins/functions/buildFishPlugin.nix
new file mode 100644
index 000000000000..1d9fc219b701
--- /dev/null
+++ b/pkgs/sets/fishPlugins/functions/buildFishPlugin.nix
@@ -0,0 +1,81 @@
+{
+  stdenv,
+  lib,
+  writeScript,
+  wrapFish,
+  writableTmpDirAsHomeHook,
+}:
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+  excludeDrvArgNames = [
+    "checkPlugins"
+    "checkFunctionDirs"
+  ];
+  extendDrvArgs =
+    finalAttrs:
+    {
+      name ? "fishplugin-${finalAttrs.pname}-${finalAttrs.version}",
+      unpackPhase ? "",
+      configurePhase ? ":",
+      buildPhase ? ":",
+
+      nativeCheckInputs ? [ ],
+      # plugin packages to add to the vendor paths of the test fish shell
+      checkPlugins ? [ ],
+      # vendor directories to add to the function path of the test fish shell
+      checkFunctionDirs ? [ ],
+      # test script to be executed in a fish shell
+      checkPhase ? "",
+      doCheck ? checkPhase != "",
+
+      strictDeps ? true,
+      __structuredAttrs ? true,
+
+      ...
+    }:
+    {
+      inherit name;
+      inherit unpackPhase configurePhase buildPhase;
+
+      installPhase = ''
+        runHook preInstall
+
+        (
+          install_vendor_files() {
+            source="$1"
+            target="$out/share/fish/vendor_$2.d"
+
+            # Check if any .fish file exists in $source
+            [ -n "$(shopt -s nullglob; echo $source/*.fish)" ] || return 0
+
+            mkdir -p $target
+            cp $source/*.fish "$target/"
+          }
+
+          install_vendor_files completions completions
+          install_vendor_files functions functions
+          install_vendor_files conf conf
+          install_vendor_files conf.d conf
+        )
+
+        runHook postInstall
+      '';
+
+      inherit doCheck;
+
+      nativeCheckInputs = [
+        writableTmpDirAsHomeHook
+        (wrapFish {
+          pluginPkgs = checkPlugins;
+          functionDirs = checkFunctionDirs;
+        })
+      ]
+      ++ nativeCheckInputs;
+
+      checkPhase = ''
+        fish "${writeScript "${finalAttrs.name}-test" checkPhase}"
+      '';
+
+      inherit strictDeps __structuredAttrs;
+    };
+}
diff --git a/pkgs/sets/fishPlugins/manual-packages.nix b/pkgs/sets/fishPlugins/manual-packages.nix
new file mode 100644
index 000000000000..a4da0a97b3ec
--- /dev/null
+++ b/pkgs/sets/fishPlugins/manual-packages.nix
@@ -0,0 +1,86 @@
+self: super: {
+  ai = self.callPackage ./non-by-name/ai.nix { };
+
+  async-prompt = self.callPackage ./non-by-name/async-prompt.nix { };
+
+  autopair = self.callPackage ./non-by-name/autopair.nix { };
+
+  aws = self.callPackage ./non-by-name/aws.nix { };
+
+  bang-bang = self.callPackage ./non-by-name/bang-bang.nix { };
+
+  bobthefish = self.callPackage ./non-by-name/bobthefish.nix { };
+
+  bobthefisher = self.callPackage ./non-by-name/bobthefisher.nix { };
+
+  colored-man-pages = self.callPackage ./non-by-name/colored-man-pages.nix { };
+
+  clownfish = self.callPackage ./non-by-name/clownfish.nix { };
+
+  bass = self.callPackage ./non-by-name/bass.nix { };
+
+  done = self.callPackage ./non-by-name/done.nix { };
+
+  exercism-cli-fish-wrapper = self.callPackage ./non-by-name/exercism-cli-fish-wrapper.nix { };
+
+  fifc = self.callPackage ./non-by-name/fifc.nix { };
+
+  fishbang = self.callPackage ./non-by-name/fishbang.nix { };
+
+  fish-bd = self.callPackage ./non-by-name/fish-bd.nix { };
+
+  # Fishtape 2.x and 3.x aren't compatible,
+  # but both versions are used in the tests of different other plugins.
+  fishtape = self.callPackage ./non-by-name/fishtape.nix { };
+  fishtape_3 = self.callPackage ./non-by-name/fishtape_3.nix { };
+
+  fish-you-should-use = self.callPackage ./non-by-name/fish-you-should-use.nix { };
+
+  foreign-env = self.callPackage ./non-by-name/foreign-env { };
+
+  forgit = self.callPackage ./non-by-name/forgit.nix { };
+
+  fzf = self.callPackage ./non-by-name/fzf.nix { };
+
+  fzf-fish = self.callPackage ./non-by-name/fzf-fish.nix { };
+
+  github-copilot-cli-fish = self.callPackage ./non-by-name/github-copilot-cli-fish.nix { };
+
+  git-abbr = self.callPackage ./non-by-name/git-abbr.nix { };
+
+  grc = self.callPackage ./non-by-name/grc.nix { };
+
+  gruvbox = self.callPackage ./non-by-name/gruvbox.nix { };
+
+  humantime-fish = self.callPackage ./non-by-name/humantime-fish.nix { };
+
+  hydro = self.callPackage ./non-by-name/hydro.nix { };
+
+  macos = self.callPackage ./non-by-name/macos.nix { };
+
+  nvm = self.callPackage ./non-by-name/nvm.nix { };
+
+  pisces = self.callPackage ./non-by-name/pisces.nix { };
+
+  plugin-git = self.callPackage ./non-by-name/plugin-git.nix { };
+
+  plugin-sudope = self.callPackage ./non-by-name/plugin-sudope.nix { };
+
+  puffer = self.callPackage ./non-by-name/puffer.nix { };
+
+  pure = self.callPackage ./non-by-name/pure.nix { };
+
+  sdkman-for-fish = self.callPackage ./non-by-name/sdkman-for-fish.nix { };
+
+  spark = self.callPackage ./non-by-name/spark.nix { };
+
+  sponge = self.callPackage ./non-by-name/sponge.nix { };
+
+  tide = self.callPackage ./non-by-name/tide.nix { };
+
+  transient-fish = self.callPackage ./non-by-name/transient-fish.nix { };
+
+  wakatime-fish = self.callPackage ./non-by-name/wakatime-fish.nix { };
+
+  z = self.callPackage ./non-by-name/z.nix { };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/ai.nix b/pkgs/sets/fishPlugins/non-by-name/ai.nix
new file mode 100644
index 000000000000..1158313e333e
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/ai.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "ai";
+  version = "0-unstable-2025-02-14";
+
+  src = fetchFromGitHub {
+    owner = "derekstavis";
+    repo = "fish-ai";
+    rev = "b22952232fbf71287c56c8a09c8be2f938d33b51";
+    hash = "sha256-ogkbNX+e5qaEbW+iO3na8JC2Xfk/9BndXRm2AcHyOmc=";
+  };
+
+  meta = {
+    description = "Don't remember the command, use AI to figure out";
+    homepage = "https://github.com/derekstavis/fish-ai";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ theobori ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/async-prompt.nix b/pkgs/sets/fishPlugins/non-by-name/async-prompt.nix
new file mode 100644
index 000000000000..ce180e4ba98d
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/async-prompt.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "async-prompt";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "acomagu";
+    repo = "fish-async-prompt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HWW9191RP//48HkAHOZ7kAAAPSBKZ+BW2FfCZB36Y+g=";
+  };
+
+  meta = {
+    description = "Make your prompt asynchronous to improve the reactivity";
+    homepage = "https://github.com/acomagu/fish-async-prompt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      figsoda
+      samasaur
+    ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/autopair.nix b/pkgs/sets/fishPlugins/non-by-name/autopair.nix
new file mode 100644
index 000000000000..486f4903bf67
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/autopair.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "autopair";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "autopair.fish";
+    tag = finalAttrs.version;
+    hash = "sha256-s1o188TlwpUQEN3X5MxUlD/2CFCpEkWu83U9O+wg3VU=";
+  };
+
+  meta = {
+    description = "Auto-complete matching pairs in the Fish command line";
+    homepage = "https://github.com/jorgebucaran/autopair.fish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      figsoda
+      kidonng
+    ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/aws.nix b/pkgs/sets/fishPlugins/non-by-name/aws.nix
new file mode 100644
index 000000000000..e67791474c16
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/aws.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "aws";
+  version = "0-unstable-2023-08-03";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "plugin-aws";
+    rev = "e53a1de3f826916cb83f6ebd34a7356af8f754d1";
+    hash = "sha256-l17v/aJ4PkjYM8kJDA0zUo87UTsfFqq+Prei/Qq0DRA=";
+  };
+
+  meta = {
+    description = "Completions and integrations with the AWS CLI";
+    homepage = "https://github.com/oh-my-fish/plugin-aws";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ theobori ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/bang-bang.nix b/pkgs/sets/fishPlugins/non-by-name/bang-bang.nix
new file mode 100644
index 000000000000..942316d0cbc4
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/bang-bang.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "bang-bang";
+  version = "0-unstable-2023-07-23";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "plugin-bang-bang";
+    rev = "ec991b80ba7d4dda7a962167b036efc5c2d79419";
+    hash = "sha256-oPPCtFN2DPuM//c48SXb4TrFRjJtccg0YPXcAo0Lxq0=";
+  };
+
+  meta = {
+    description = "Bash style history substitution for Oh My Fish";
+    homepage = "https://github.com/oh-my-fish/plugin-bang-bang";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ theobori ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/bass.nix b/pkgs/sets/fishPlugins/non-by-name/bass.nix
new file mode 100644
index 000000000000..77b570cb1605
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/bass.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  python3,
+}:
+
+buildFishPlugin {
+  pname = "bass";
+  version = "1.0-unstable-2023-12-17";
+
+  src = fetchFromGitHub {
+    owner = "edc";
+    repo = "bass";
+    rev = "79b62958ecf4e87334f24d6743e5766475bcf4d0";
+    hash = "sha256-3d/qL+hovNA4VMWZ0n1L+dSM1lcz7P5CQJyy+/8exTc=";
+  };
+
+  #buildFishplugin will only move the .fish files, but bass also relies on python
+  postInstall = ''
+    cp functions/__bass.py $out/share/fish/vendor_functions.d/
+  '';
+
+  nativeCheckInputs = [ python3 ];
+  checkPhase = ''
+    make test
+  '';
+
+  meta = {
+    description = "Fish function making it easy to use utilities written for Bash in Fish shell";
+    homepage = "https://github.com/edc/bass";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/bobthefish.nix b/pkgs/sets/fishPlugins/non-by-name/bobthefish.nix
new file mode 100644
index 000000000000..107a89a5c265
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/bobthefish.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "bobthefish";
+  version = "0-unstable-2026-05-20";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "theme-bobthefish";
+    rev = "72a89d424644d087c182843a48fbf0a43c796f31";
+    hash = "sha256-wzC+PNpKCJy4zRAdY9wagrgUulAMb8B6lrwc106P7Zc=";
+  };
+
+  meta = {
+    description = "Powerline-style, Git-aware fish theme optimized for awesome";
+    homepage = "https://github.com/oh-my-fish/theme-bobthefish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      Scrumplex
+      thegu5
+    ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/bobthefisher.nix b/pkgs/sets/fishPlugins/non-by-name/bobthefisher.nix
new file mode 100644
index 000000000000..a18139c4ac51
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/bobthefisher.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "bobthefisher";
+  version = "0-unstable-2023-10-25";
+
+  src = fetchFromGitHub {
+    owner = "Scrumplex";
+    repo = "bobthefisher";
+    rev = "f4179a14b087c7fbfc2e892da429adad40a39e44";
+    hash = "sha256-l1DHSZa40BX2/4GCjm5E53UOeFEnMioWbZtCW14WX6k=";
+  };
+
+  meta = {
+    description = "Powerline-style, Git-aware fish theme optimized for awesome (fork of bobthefish)";
+    homepage = "https://github.com/Scrumplex/bobthefisher";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/clownfish.nix b/pkgs/sets/fishPlugins/non-by-name/clownfish.nix
new file mode 100644
index 000000000000..79345f73687e
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/clownfish.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin {
+  pname = "clownfish";
+  version = "0-unstable-2021-01-17";
+
+  src = fetchFromGitHub {
+    owner = "IlanCosman";
+    repo = "clownfish";
+    rev = "a0db28d8280d05561b8f48c0465480725feeca4c";
+    hash = "sha256-S/UeBID+3Jix0i/qo645WjkC6uZ3bYQK7N7Ulv2MuxM=";
+  };
+
+  meta = {
+    description = "Fish function to mock the behaviour of commands";
+    homepage = "https://github.com/IlanCosman/clownfish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ euxane ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/colored-man-pages.nix b/pkgs/sets/fishPlugins/non-by-name/colored-man-pages.nix
new file mode 100644
index 000000000000..4ba126afcfec
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/colored-man-pages.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin {
+  pname = "colored-man-pages";
+  version = "0-unstable-2022-04-30";
+
+  src = fetchFromGitHub {
+    owner = "patrickf1";
+    repo = "colored_man_pages.fish";
+    rev = "f885c2507128b70d6c41b043070a8f399988bc7a";
+    hash = "sha256-ii9gdBPlC1/P1N9xJzqomrkyDqIdTg+iCg0mwNVq2EU=";
+  };
+
+  meta = {
+    description = "Fish shell plugin to colorize man pages";
+    homepage = "https://github.com/PatrickF1/colored_man_pages.fish";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jocelynthode ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/done.nix b/pkgs/sets/fishPlugins/non-by-name/done.nix
new file mode 100644
index 000000000000..1d5eb0d00a25
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/done.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  fishtape,
+  jq,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "done";
+  version = "1.21.1";
+
+  src = fetchFromGitHub {
+    owner = "franciscolourenco";
+    repo = "done";
+    rev = finalAttrs.version;
+    hash = "sha256-GZ1ZpcaEfbcex6XvxOFJDJqoD9C5out0W4bkkn768r0=";
+  };
+
+  postPatch = ''
+    substituteInPlace conf.d/done.fish \
+      --replace-fail " jq " " ${lib.getExe jq} " \
+      --replace-fail "and type -q jq" "and type -q ${lib.getExe jq}"
+  '';
+
+  checkPlugins = [ fishtape ];
+  checkPhase = ''
+    fishtape test/done.fish
+  '';
+
+  meta = {
+    description = "Automatically receive notifications when long processes finish";
+    homepage = "https://github.com/franciscolourenco/done";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      malo
+      rexies
+    ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/exercism-cli-fish-wrapper.nix b/pkgs/sets/fishPlugins/non-by-name/exercism-cli-fish-wrapper.nix
new file mode 100644
index 000000000000..6437ab515eb9
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/exercism-cli-fish-wrapper.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+buildFishPlugin {
+  pname = "exercism-cli-fish-wrapper";
+  version = "0-unstable-2026-09-29";
+
+  src = fetchFromGitHub {
+    owner = "glennj";
+    repo = "exercism-cli-fish-wrapper";
+    rev = "36cf30be3fa00a69382d00af514ff3222626394f";
+    hash = "sha256-51mC2IOwSvH6QZpYNfpp2DofN69JRxDZjSXfzNM1Qm0=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Fish wrapper for the Exercism CLI";
+    homepage = "https://github.com/glennj/exercism-cli-fish-wrapper";
+    license = lib.licenses.unfree; # No upstream license
+    maintainers = with lib.maintainers; [ anomalocaris ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/fifc.nix b/pkgs/sets/fishPlugins/non-by-name/fifc.nix
new file mode 100644
index 000000000000..d3735905ed2a
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/fifc.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "fifc";
+  version = "0.3.4";
+
+  src = fetchFromGitHub {
+    owner = "gazorby";
+    repo = "fifc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-huBcOdjiRztGyqcMX4vnrr8lLjtWBcCYvBLXr1JNNQs=";
+  };
+
+  meta = {
+    description = "Fzf powers on top of fish completion engine and allows customizable completion rules";
+    homepage = "https://github.com/gazorby/fifc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hmajid2301 ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/fish-bd.nix b/pkgs/sets/fishPlugins/non-by-name/fish-bd.nix
new file mode 100644
index 000000000000..8f2ff58a5cfe
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/fish-bd.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "fish-bd";
+  version = "1.3.3";
+
+  src = fetchFromGitHub {
+    owner = "0rax";
+    repo = "fish-bd";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-GeWjoakXa0t2TsMC/wpLEmsSVGhHFhBVK3v9eyQdzv0=";
+  };
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Fish plugin to quickly go back to a parent directory up in your current working directory tree";
+    homepage = "https://github.com/0rax/fish-bd";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anomalocaris ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/fish-you-should-use.nix b/pkgs/sets/fishPlugins/non-by-name/fish-you-should-use.nix
new file mode 100644
index 000000000000..96c2e07447f3
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/fish-you-should-use.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+buildFishPlugin {
+  pname = "fish-you-should-use";
+  version = "0-unstable-2022-02-13";
+
+  src = fetchFromGitHub {
+    owner = "paysonwallach";
+    repo = "fish-you-should-use";
+    rev = "a332823512c0b51e71516ebb8341db0528c87926";
+    hash = "sha256-MmGDFTgxEFgHdX95OjH3jKsVG1hdwo6bRht+Lvvqe5Y=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Fish plugin that reminds you to use your aliases";
+    homepage = "https://github.com/paysonwallach/fish-you-should-use";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ anomalocaris ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/fishbang.nix b/pkgs/sets/fishPlugins/non-by-name/fishbang.nix
new file mode 100644
index 000000000000..0efced780dca
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/fishbang.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin {
+  pname = "fishbang";
+  version = "0-unstable-2025-01-10";
+
+  src = fetchFromGitHub {
+    owner = "BrewingWeasel";
+    repo = "fishbang";
+    rev = "f8d2721ac5508dbda54a666ebf12f1492c478277";
+    hash = "sha256-VHtjt3Xobvs0DTXJ1mFU8i84EEsNQv3yqbhjs7c1mNE=";
+  };
+
+  meta = {
+    description = "Bash bang commands for fish";
+    homepage = "https://github.com/BrewingWeasel/fishbang";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.marcel ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/fishtape.nix b/pkgs/sets/fishPlugins/non-by-name/fishtape.nix
new file mode 100644
index 000000000000..33266f0f317a
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/fishtape.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "fishtape";
+  version = "2.1.3";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "fishtape";
+    tag = finalAttrs.version;
+    hash = "sha256-bYo7AQx+xBHwowaRHgiaXuONlMQ1Mm578Q9CLTT0rDc=";
+  };
+
+  checkFunctionDirs = [ "./" ]; # fishtape is introspective
+  checkPhase = ''
+    rm test/tty.fish  # test expects a tty
+    fishtape test/*.fish
+  '';
+
+  preInstall = ''
+    # move the function script in the proper sub-directory
+    mkdir functions
+    mv fishtape.fish functions/
+  '';
+
+  meta = {
+    description = "TAP-based test runner for Fish";
+    homepage = "https://github.com/jorgebucaran/fishtape";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ euxane ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/fishtape_3.nix b/pkgs/sets/fishPlugins/non-by-name/fishtape_3.nix
new file mode 100644
index 000000000000..cdad2a233e20
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/fishtape_3.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "fishtape";
+  version = "3.0.1";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "fishtape";
+    tag = finalAttrs.version;
+    hash = "sha256-Sp2IarJe2SVBH1pD7pdDnXrndG4h3b5G4f3SMBceShw=";
+  };
+
+  checkFunctionDirs = [ "./functions" ]; # fishtape is introspective
+  checkPhase = ''
+    fishtape tests/*.fish
+  '';
+
+  meta = {
+    description = "100% pure-Fish test runner";
+    homepage = "https://github.com/jorgebucaran/fishtape";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ euxane ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/foreign-env/default.nix b/pkgs/sets/fishPlugins/non-by-name/foreign-env/default.nix
new file mode 100644
index 000000000000..e19dd23c8d99
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/foreign-env/default.nix
@@ -0,0 +1,33 @@
+{
+  bash,
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin {
+  pname = "foreign-env";
+  version = "0-unstable-2023-08-23";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "plugin-foreign-env";
+    rev = "7f0cf099ae1e1e4ab38f46350ed6757d54471de7";
+    hash = "sha256-4+k5rSoxkTtYFh/lEjhRkVYa2S4KEzJ/IJbyJl+rJjQ=";
+  };
+
+  preInstall = ''
+    sed -i -e "s|bash|${lib.getExe bash}|" functions/fenv.main.fish
+  '';
+
+  meta = {
+    description = "Foreign environment interface for Fish shell";
+    homepage = "https://github.com/oh-my-fish/plugin-foreign-env";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jgillich
+      prince213
+    ];
+    platforms = with lib.platforms; unix;
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/forgit.nix b/pkgs/sets/fishPlugins/non-by-name/forgit.nix
new file mode 100644
index 000000000000..f57b410846d7
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/forgit.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  bashNonInteractive,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "forgit";
+  version = "26.11.0";
+
+  src = fetchFromGitHub {
+    owner = "wfxr";
+    repo = "forgit";
+    tag = finalAttrs.version;
+    hash = "sha256-XjGNq7ezjX6xPTS0p/1b0An9fFGn3Xm+4ojuq2EZf1I=";
+  };
+
+  buildInputs = [
+    bashNonInteractive
+  ];
+
+  postInstall = ''
+    cp -r bin $out/share/fish/vendor_conf.d/
+  '';
+
+  meta = {
+    description = "Utility tool powered by fzf for using git interactively";
+    homepage = "https://github.com/wfxr/forgit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ happysalada ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/fzf-fish.nix b/pkgs/sets/fishPlugins/non-by-name/fzf-fish.nix
new file mode 100644
index 000000000000..e5b6c9d7355f
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/fzf-fish.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  pkgs,
+  buildFishPlugin,
+  fetchFromGitHub,
+  fd,
+  unixtools,
+  procps,
+  clownfish,
+  fishtape_3,
+}:
+let
+  # we want `pkgs.fzf`, not `fishPlugins.fzf`
+  inherit (pkgs) fzf;
+in
+buildFishPlugin (finalAttrs: {
+  pname = "fzf.fish";
+  version = "11.0";
+
+  src = fetchFromGitHub {
+    owner = "PatrickF1";
+    repo = "fzf.fish";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-H7HgYT+okuVXo2SinrSs+hxAKCn4Q4su7oMbebKd/7s=";
+  };
+
+  nativeCheckInputs = [
+    fzf
+    fd
+    unixtools.script
+    procps
+  ];
+  checkPlugins = [
+    clownfish
+    fishtape_3
+  ];
+  checkFunctionDirs = [ "./functions" ];
+  checkPhase = ''
+    # Disable git tests which inspect the project's git repo, which isn't
+    # possible since we strip the impure .git from our build input
+    rm -r tests/*git*
+    rm -r tests/preview_changed_file/modified_path_with_spaces.fish
+    rm -r tests/preview_changed_file/renamed_path_modifications.fish
+
+    # Disable tests that are failing, probably because of our wrappers
+    rm -r tests/configure_bindings
+    rm -r tests/search_variables
+
+    # Disable tests that are failing, because there is not 'rev' command
+    rm tests/preview_file/custom_file_preview.fish
+  ''
+  + (
+    if stdenv.hostPlatform.isDarwin then
+      ''script /dev/null fish -c "fishtape tests/*/*.fish"''
+    else
+      ''script -c 'fish -c "fishtape tests/*/*.fish"' ''
+  );
+
+  meta = {
+    description = "Augment your fish command line with fzf key bindings";
+    homepage = "https://github.com/PatrickF1/fzf.fish";
+    changelog = "https://github.com/PatrickF1/fzf.fish/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      euxane
+      natsukium
+    ];
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/fzf.nix b/pkgs/sets/fishPlugins/non-by-name/fzf.nix
new file mode 100644
index 000000000000..42f8d186531c
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/fzf.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "fzf";
+  version = "0.16.6-unstable-2021-05-12";
+
+  src = fetchFromGitHub {
+    owner = "jethrokuan";
+    repo = "fzf";
+    rev = "479fa67d7439b23095e01b64987ae79a91a4e283";
+    hash = "sha256-28QW/WTLckR4lEfHv6dSotwkAKpNJFCShxmKFGQQ1Ew=";
+  };
+
+  meta = {
+    description = "Ef-fish-ient fish keybindings for fzf";
+    homepage = "https://github.com/jethrokuan/fzf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/git-abbr.nix b/pkgs/sets/fishPlugins/non-by-name/git-abbr.nix
new file mode 100644
index 000000000000..c9a0d588c0e4
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/git-abbr.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "fish-git-abbr";
+  version = "0.2.1-unstable-2023-06-19";
+
+  src = fetchFromGitHub {
+    owner = "lewisacidic";
+    repo = "fish-git-abbr";
+    rev = "dc590a5b9d9d2095f95f7d90608b48e55bea0b0e";
+    hash = "sha256-6z3Wr2t8CP85xVEp6UCYaM2KC9PX4MDyx19f/wjHkb0=";
+  };
+
+  meta = {
+    description = "Abbreviations for git for the fish shell 🐟";
+    homepage = "https://github.com/lewisacidic/fish-git-abbr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hmajid2301 ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/github-copilot-cli-fish.nix b/pkgs/sets/fishPlugins/non-by-name/github-copilot-cli-fish.nix
new file mode 100644
index 000000000000..83af2eabbd50
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/github-copilot-cli-fish.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "github-copilot-cli.fish";
+  version = "0.1.33.1";
+
+  src = fetchFromGitHub {
+    owner = "z11i";
+    repo = "github-copilot-cli.fish";
+    tag = finalAttrs.version;
+    hash = "sha256-CFXbeO0euC/UtvQV0KCz4WQfdJgsuXKPM6M9oaw7hvg=";
+  };
+
+  meta = {
+    description = "GitHub Copilot CLI aliases for Fish Shell";
+    homepage = "https://github.com/z11i/github-copilot-cli.fish";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.malo ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/grc.nix b/pkgs/sets/fishPlugins/non-by-name/grc.nix
new file mode 100644
index 000000000000..fc88e4c41707
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/grc.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin {
+  pname = "grc";
+  version = "0-unstable-2022-05-24";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "plugin-grc";
+    rev = "61de7a8a0d7bda3234f8703d6e07c671992eb079";
+    hash = "sha256-NQa12L0zlEz2EJjMDhWUhw5cz/zcFokjuCK5ZofTn+Q=";
+  };
+
+  postInstall = ''
+    cp conf.d/executables $out/share/fish/vendor_conf.d/
+  '';
+
+  meta = {
+    description = "Grc Colourizer for some commands on Fish shell";
+    homepage = "https://github.com/oh-my-fish/plugin-grc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ onny ];
+    platforms = with lib.platforms; unix;
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/gruvbox.nix b/pkgs/sets/fishPlugins/non-by-name/gruvbox.nix
new file mode 100644
index 000000000000..c4822659f699
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/gruvbox.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "gruvbox";
+  version = "0-unstable-2021-10-12";
+  src = fetchFromGitHub {
+    owner = "jomik";
+    repo = "fish-gruvbox";
+    rev = "80a6f3a7b31beb6f087b0c56cbf3470204759d1c";
+    hash = "sha256-vL2/Nm9Z9cdaptx8sJqbX5AnRtfd68x4ZKWdQk5Cngo=";
+  };
+  meta = {
+    description = "Gruvbox theme for fish shell";
+    homepage = "https://github.com/Jomik/fish-gruvbox";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ msladecek ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/humantime-fish.nix b/pkgs/sets/fishPlugins/non-by-name/humantime-fish.nix
new file mode 100644
index 000000000000..c9a173e571af
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/humantime-fish.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  fishtape,
+}:
+buildFishPlugin {
+  pname = "humantime-fish";
+  version = "1.0.0-unstable-2022-04-08";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "humantime.fish";
+    rev = "53b2adb4c6aff0da569c931a3cc006efcd0e7219";
+    hash = "sha256-792rPsf2WDIYcP8gn6TbHh9RZvskfOAL/oKfpilaLh0=";
+  };
+
+  checkPlugins = [ fishtape ];
+  checkPhase = ''
+    fishtape tests/humantime.fish
+  '';
+
+  meta = {
+    description = "Turn milliseconds into a human-readable string in Fish";
+    homepage = "https://github.com/jorgebucaran/humantime.fish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/hydro.nix b/pkgs/sets/fishPlugins/non-by-name/hydro.nix
new file mode 100644
index 000000000000..11a956e4e001
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/hydro.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+buildFishPlugin {
+  pname = "hydro";
+  version = "0-unstable-2026-02-24";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "hydro";
+    rev = "f130b55ee3eaf099eccf588e2a62e5447068d120";
+    hash = "sha256-Dfq974KpD1mtQKznIlkXfZfDnSF/4MfLTA18Ak0LADE=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Ultra-pure, lag-free prompt with async Git status";
+    homepage = "https://github.com/jorgebucaran/hydro";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ higherorderlogic ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/macos.nix b/pkgs/sets/fishPlugins/non-by-name/macos.nix
new file mode 100644
index 000000000000..6aae18baa20e
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/macos.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "macos";
+  version = "7.3.0";
+
+  src = fetchFromGitHub {
+    owner = "halostatue";
+    repo = "fish-macos";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VKJp+7YzqHMNniWs4aGq0gR11mPJU4gPIEgUPhdfA30=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "MacOS functions for Fish";
+    homepage = "https://github.com/halostatue/fish-macos";
+    changelog = "https://github.com/halostatue/fish-macos/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.samasaur ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/nvm.nix b/pkgs/sets/fishPlugins/non-by-name/nvm.nix
new file mode 100644
index 000000000000..f93482bd6a6a
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/nvm.nix
@@ -0,0 +1,24 @@
+{
+  buildFishPlugin,
+  fetchFromGitHub,
+  lib,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "nvm";
+  version = "2.2.18";
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "nvm.fish";
+    tag = finalAttrs.version;
+    hash = "sha256-u3qhoYBDZ0zBHbD+arDxLMM8XoLQlNI+S84wnM3nDzg=";
+  };
+
+  meta = {
+    description = "Node.js version manager you'll adore, crafted just for Fish";
+    homepage = "https://github.com/jorgebucaran/nvm.fish";
+    changelog = "https://github.com/jorgebucaran/nvm.fish/releases/tag/${finalAttrs.version}/CHANGELOG.md";
+    downloadPage = "https://github.com/jorgebucaran/nvm.fish/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pta2002 ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/pisces.nix b/pkgs/sets/fishPlugins/non-by-name/pisces.nix
new file mode 100644
index 000000000000..f94e7922daf2
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/pisces.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "pisces";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "laughedelic";
+    repo = "pisces";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Oou2IeNNAqR00ZT3bss/DbhrJjGeMsn9dBBYhgdafBw=";
+  };
+
+  meta = {
+    description = "Paired symbols in the command line";
+    homepage = "https://github.com/laughedelic/pisces";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ vanilla ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/plugin-git.nix b/pkgs/sets/fishPlugins/non-by-name/plugin-git.nix
new file mode 100644
index 000000000000..ad64be7edb63
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/plugin-git.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "plugin-git";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "jhillyerd";
+    repo = "plugin-git";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2+CX9ZGNkois7h3m30VG19Cf4ykRdoiPpEVxJMk75I4=";
+  };
+
+  meta = {
+    description = "Git plugin for fish (similar to oh-my-zsh git)";
+    homepage = "https://github.com/jhillyerd/plugin-git";
+    changelog = "https://github.com/jhillyerd/plugin-git/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      unsolvedcypher
+    ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/plugin-sudope.nix b/pkgs/sets/fishPlugins/non-by-name/plugin-sudope.nix
new file mode 100644
index 000000000000..58907dc9c2af
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/plugin-sudope.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+buildFishPlugin {
+  pname = "plugin-sudope";
+  version = "0-unstable-2025-09-16";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "plugin-sudope";
+    rev = "4ad91e49329811939c3a09221a95e620c3964b17";
+    hash = "sha256-OsgThGY/tGF/XBQFyXTY9qYf50B01wEH93lqWEAxZPY=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Fish plugin to quickly put 'sudo' in your command";
+    homepage = "https://github.com/oh-my-fish/plugin-sudope";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ anomalocaris ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/puffer.nix b/pkgs/sets/fishPlugins/non-by-name/puffer.nix
new file mode 100644
index 000000000000..a019f8086be2
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/puffer.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "puffer";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "nickeb96";
+    repo = "puffer-fish";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MdeegvBu/AqvaMu0g1UHKBvfb6SHUiTUiA62h87r/Xg=";
+  };
+
+  meta = {
+    description = "Text Expansions for Fish";
+    homepage = "https://github.com/nickeb96/puffer-fish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ quantenzitrone ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/pure.nix b/pkgs/sets/fishPlugins/non-by-name/pure.nix
new file mode 100644
index 000000000000..71e1d46c0740
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/pure.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  git,
+  fishtape_3,
+  nix-update-script,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "pure";
+  version = "4.19.0";
+
+  src = fetchFromGitHub {
+    owner = "pure-fish";
+    repo = "pure";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8rxCmKu1pvBMm+/Ski7q3ikNnnX3gAqQ0jo0f2mIXrI=";
+  };
+
+  nativeCheckInputs = [ git ];
+  checkPlugins = [ fishtape_3 ];
+  checkPhase = ''
+    rm tests/pure_tools_installer.test.fish
+    rm tests/_pure_uninstall.test.fish
+
+    fishtape tests/*.test.fish
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pretty, minimal and fast Fish prompt, ported from zsh";
+    homepage = "https://github.com/pure-fish/pure";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ euxane ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/sdkman-for-fish.nix b/pkgs/sets/fishPlugins/non-by-name/sdkman-for-fish.nix
new file mode 100644
index 000000000000..9e93f7d996df
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/sdkman-for-fish.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "sdkman-for-fish";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "reitzig";
+    repo = "sdkman-for-fish";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-7cgyR3hQ30Jv+9lJS5qaBvSaI/0YVT8xPXlUhDBTdFc=";
+  };
+
+  meta = {
+    description = "Adds support for SDKMAN! to fish";
+    homepage = "https://github.com/reitzig/sdkman-for-fish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ giorgiga ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/spark.nix b/pkgs/sets/fishPlugins/non-by-name/spark.nix
new file mode 100644
index 000000000000..818536596f3f
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/spark.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+let
+  self = buildFishPlugin {
+    pname = "spark";
+    version = "1.2.0";
+
+    src = fetchFromGitHub {
+      owner = "jorgebucaran";
+      repo = "spark.fish";
+      tag = self.version;
+      hash = "sha256-AIFj7lz+QnqXGMBCfLucVwoBR3dcT0sLNPrQxA5qTuU=";
+    };
+
+    meta = {
+      description = "Sparklines for Fish";
+      homepage = "https://github.com/jorgebucaran/spark.fish";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ theobori ];
+    };
+  };
+in
+self
diff --git a/pkgs/sets/fishPlugins/non-by-name/sponge.nix b/pkgs/sets/fishPlugins/non-by-name/sponge.nix
new file mode 100644
index 000000000000..aacfeb7144f3
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/sponge.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "sponge";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "meaningful-ooo";
+    repo = "sponge";
+    tag = finalAttrs.version;
+    hash = "sha256-MdcZUDRtNJdiyo2l9o5ma7nAX84xEJbGFhAVhK+Zm1w=";
+  };
+
+  meta = {
+    description = "Keeps your fish shell history clean from typos, incorrectly used commands and everything you don't want to store due to privacy reasons";
+    homepage = "https://github.com/meaningful-ooo/sponge";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ quantenzitrone ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/tide.nix b/pkgs/sets/fishPlugins/non-by-name/tide.nix
new file mode 100644
index 000000000000..d1c4da650eed
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/tide.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+# Due to a quirk in tide breaking wrapFish, we need to add additional commands in the config.fish
+# Refer to the following comment to get you setup: https://github.com/NixOS/nixpkgs/pull/201646#issuecomment-1320893716
+buildFishPlugin (finalAttrs: {
+  pname = "tide";
+  version = "6.2.1";
+
+  src = fetchFromGitHub {
+    owner = "IlanCosman";
+    repo = "tide";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IK4xXwZOYq81NDWlxdPN+HJ8ixnrn2iIAtQYOM8ZMKQ=";
+  };
+
+  #buildFishplugin will only move the .fish files, but tide has a tide configure function
+  postInstall = ''
+    cp -R functions/tide $out/share/fish/vendor_functions.d/
+  '';
+
+  meta = {
+    description = "Ultimate Fish prompt";
+    homepage = "https://github.com/IlanCosman/tide";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jocelynthode ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/transient-fish.nix b/pkgs/sets/fishPlugins/non-by-name/transient-fish.nix
new file mode 100644
index 000000000000..e075197c2a7f
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/transient-fish.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "transient-fish";
+  version = "0-unstable-2024-03-10";
+
+  src = fetchFromGitHub {
+    owner = "zzhaolei";
+    repo = "transient.fish";
+    rev = "be0093f1799462a93953e69896496dee4d063fd6";
+    hash = "sha256-rEkCimnkxcydKRI2y4DxEM7FD7F2/cGTZJN2Edq/Acc=";
+  };
+
+  meta = {
+    description = "Fish plugin to enable a transient prompt";
+    homepage = "https://github.com/zzhaolei/transient.fish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iynaix ];
+  };
+}
diff --git a/pkgs/sets/fishPlugins/non-by-name/wakatime-fish.nix b/pkgs/sets/fishPlugins/non-by-name/wakatime-fish.nix
new file mode 100644
index 000000000000..8456e8c69c45
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/wakatime-fish.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  wakatime-cli,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "wakatime-fish";
+  version = "0.0.6";
+
+  src = fetchFromGitHub {
+    owner = "ik11235";
+    repo = "wakatime.fish";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Hsr69n4fCvPc64NztgaBZQuR0znkzlL8Uotw9Jf2S1o=";
+  };
+
+  preFixup = ''
+    substituteInPlace $out/share/fish/vendor_conf.d/wakatime.fish \
+      --replace-fail "if type -p wakatime" "if type -p ${lib.getExe wakatime-cli}" \
+      --replace-fail "(type -p wakatime)" "${lib.getExe wakatime-cli}"
+  '';
+
+  meta = {
+    description = "Fish plugin for wakatime";
+    homepage = "https://github.com/ik11235/wakatime.fish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ocfox ];
+  };
+})
diff --git a/pkgs/sets/fishPlugins/non-by-name/z.nix b/pkgs/sets/fishPlugins/non-by-name/z.nix
new file mode 100644
index 000000000000..328f8120d31a
--- /dev/null
+++ b/pkgs/sets/fishPlugins/non-by-name/z.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "z";
+  version = "0-unstable-2022-04-08";
+
+  src = fetchFromGitHub {
+    owner = "jethrokuan";
+    repo = "z";
+    rev = "85f863f20f24faf675827fb00f3a4e15c7838d76";
+    hash = "sha256-+FUBM7CodtZrYKqU542fQD+ZDGrd2438trKM0tIESs0=";
+  };
+
+  meta = {
+    description = "Pure-fish z directory jumping";
+    homepage = "https://github.com/jethrokuan/z";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+  };
+}
diff --git a/pkgs/shells/fish/plugins/ai.nix b/pkgs/shells/fish/plugins/ai.nix
deleted file mode 100644
index 1158313e333e..000000000000
--- a/pkgs/shells/fish/plugins/ai.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin {
-  pname = "ai";
-  version = "0-unstable-2025-02-14";
-
-  src = fetchFromGitHub {
-    owner = "derekstavis";
-    repo = "fish-ai";
-    rev = "b22952232fbf71287c56c8a09c8be2f938d33b51";
-    hash = "sha256-ogkbNX+e5qaEbW+iO3na8JC2Xfk/9BndXRm2AcHyOmc=";
-  };
-
-  meta = {
-    description = "Don't remember the command, use AI to figure out";
-    homepage = "https://github.com/derekstavis/fish-ai";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ theobori ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/async-prompt.nix b/pkgs/shells/fish/plugins/async-prompt.nix
deleted file mode 100644
index ce180e4ba98d..000000000000
--- a/pkgs/shells/fish/plugins/async-prompt.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "async-prompt";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "acomagu";
-    repo = "fish-async-prompt";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-HWW9191RP//48HkAHOZ7kAAAPSBKZ+BW2FfCZB36Y+g=";
-  };
-
-  meta = {
-    description = "Make your prompt asynchronous to improve the reactivity";
-    homepage = "https://github.com/acomagu/fish-async-prompt";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      figsoda
-      samasaur
-    ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/autopair.nix b/pkgs/shells/fish/plugins/autopair.nix
deleted file mode 100644
index 486f4903bf67..000000000000
--- a/pkgs/shells/fish/plugins/autopair.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "autopair";
-  version = "1.0.4";
-
-  src = fetchFromGitHub {
-    owner = "jorgebucaran";
-    repo = "autopair.fish";
-    tag = finalAttrs.version;
-    hash = "sha256-s1o188TlwpUQEN3X5MxUlD/2CFCpEkWu83U9O+wg3VU=";
-  };
-
-  meta = {
-    description = "Auto-complete matching pairs in the Fish command line";
-    homepage = "https://github.com/jorgebucaran/autopair.fish";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      figsoda
-      kidonng
-    ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/aws.nix b/pkgs/shells/fish/plugins/aws.nix
deleted file mode 100644
index e67791474c16..000000000000
--- a/pkgs/shells/fish/plugins/aws.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin {
-  pname = "aws";
-  version = "0-unstable-2023-08-03";
-
-  src = fetchFromGitHub {
-    owner = "oh-my-fish";
-    repo = "plugin-aws";
-    rev = "e53a1de3f826916cb83f6ebd34a7356af8f754d1";
-    hash = "sha256-l17v/aJ4PkjYM8kJDA0zUo87UTsfFqq+Prei/Qq0DRA=";
-  };
-
-  meta = {
-    description = "Completions and integrations with the AWS CLI";
-    homepage = "https://github.com/oh-my-fish/plugin-aws";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ theobori ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/bang-bang.nix b/pkgs/shells/fish/plugins/bang-bang.nix
deleted file mode 100644
index 942316d0cbc4..000000000000
--- a/pkgs/shells/fish/plugins/bang-bang.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin {
-  pname = "bang-bang";
-  version = "0-unstable-2023-07-23";
-
-  src = fetchFromGitHub {
-    owner = "oh-my-fish";
-    repo = "plugin-bang-bang";
-    rev = "ec991b80ba7d4dda7a962167b036efc5c2d79419";
-    hash = "sha256-oPPCtFN2DPuM//c48SXb4TrFRjJtccg0YPXcAo0Lxq0=";
-  };
-
-  meta = {
-    description = "Bash style history substitution for Oh My Fish";
-    homepage = "https://github.com/oh-my-fish/plugin-bang-bang";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ theobori ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/bass.nix b/pkgs/shells/fish/plugins/bass.nix
deleted file mode 100644
index 77b570cb1605..000000000000
--- a/pkgs/shells/fish/plugins/bass.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  python3,
-}:
-
-buildFishPlugin {
-  pname = "bass";
-  version = "1.0-unstable-2023-12-17";
-
-  src = fetchFromGitHub {
-    owner = "edc";
-    repo = "bass";
-    rev = "79b62958ecf4e87334f24d6743e5766475bcf4d0";
-    hash = "sha256-3d/qL+hovNA4VMWZ0n1L+dSM1lcz7P5CQJyy+/8exTc=";
-  };
-
-  #buildFishplugin will only move the .fish files, but bass also relies on python
-  postInstall = ''
-    cp functions/__bass.py $out/share/fish/vendor_functions.d/
-  '';
-
-  nativeCheckInputs = [ python3 ];
-  checkPhase = ''
-    make test
-  '';
-
-  meta = {
-    description = "Fish function making it easy to use utilities written for Bash in Fish shell";
-    homepage = "https://github.com/edc/bass";
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/shells/fish/plugins/bobthefish.nix b/pkgs/shells/fish/plugins/bobthefish.nix
deleted file mode 100644
index 107a89a5c265..000000000000
--- a/pkgs/shells/fish/plugins/bobthefish.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin {
-  pname = "bobthefish";
-  version = "0-unstable-2026-05-20";
-
-  src = fetchFromGitHub {
-    owner = "oh-my-fish";
-    repo = "theme-bobthefish";
-    rev = "72a89d424644d087c182843a48fbf0a43c796f31";
-    hash = "sha256-wzC+PNpKCJy4zRAdY9wagrgUulAMb8B6lrwc106P7Zc=";
-  };
-
-  meta = {
-    description = "Powerline-style, Git-aware fish theme optimized for awesome";
-    homepage = "https://github.com/oh-my-fish/theme-bobthefish";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      Scrumplex
-      thegu5
-    ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/bobthefisher.nix b/pkgs/shells/fish/plugins/bobthefisher.nix
deleted file mode 100644
index a18139c4ac51..000000000000
--- a/pkgs/shells/fish/plugins/bobthefisher.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin {
-  pname = "bobthefisher";
-  version = "0-unstable-2023-10-25";
-
-  src = fetchFromGitHub {
-    owner = "Scrumplex";
-    repo = "bobthefisher";
-    rev = "f4179a14b087c7fbfc2e892da429adad40a39e44";
-    hash = "sha256-l1DHSZa40BX2/4GCjm5E53UOeFEnMioWbZtCW14WX6k=";
-  };
-
-  meta = {
-    description = "Powerline-style, Git-aware fish theme optimized for awesome (fork of bobthefish)";
-    homepage = "https://github.com/Scrumplex/bobthefisher";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Scrumplex ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/build-fish-plugin.nix b/pkgs/shells/fish/plugins/build-fish-plugin.nix
deleted file mode 100644
index 1d9fc219b701..000000000000
--- a/pkgs/shells/fish/plugins/build-fish-plugin.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  stdenv,
-  lib,
-  writeScript,
-  wrapFish,
-  writableTmpDirAsHomeHook,
-}:
-lib.extendMkDerivation {
-  constructDrv = stdenv.mkDerivation;
-  excludeDrvArgNames = [
-    "checkPlugins"
-    "checkFunctionDirs"
-  ];
-  extendDrvArgs =
-    finalAttrs:
-    {
-      name ? "fishplugin-${finalAttrs.pname}-${finalAttrs.version}",
-      unpackPhase ? "",
-      configurePhase ? ":",
-      buildPhase ? ":",
-
-      nativeCheckInputs ? [ ],
-      # plugin packages to add to the vendor paths of the test fish shell
-      checkPlugins ? [ ],
-      # vendor directories to add to the function path of the test fish shell
-      checkFunctionDirs ? [ ],
-      # test script to be executed in a fish shell
-      checkPhase ? "",
-      doCheck ? checkPhase != "",
-
-      strictDeps ? true,
-      __structuredAttrs ? true,
-
-      ...
-    }:
-    {
-      inherit name;
-      inherit unpackPhase configurePhase buildPhase;
-
-      installPhase = ''
-        runHook preInstall
-
-        (
-          install_vendor_files() {
-            source="$1"
-            target="$out/share/fish/vendor_$2.d"
-
-            # Check if any .fish file exists in $source
-            [ -n "$(shopt -s nullglob; echo $source/*.fish)" ] || return 0
-
-            mkdir -p $target
-            cp $source/*.fish "$target/"
-          }
-
-          install_vendor_files completions completions
-          install_vendor_files functions functions
-          install_vendor_files conf conf
-          install_vendor_files conf.d conf
-        )
-
-        runHook postInstall
-      '';
-
-      inherit doCheck;
-
-      nativeCheckInputs = [
-        writableTmpDirAsHomeHook
-        (wrapFish {
-          pluginPkgs = checkPlugins;
-          functionDirs = checkFunctionDirs;
-        })
-      ]
-      ++ nativeCheckInputs;
-
-      checkPhase = ''
-        fish "${writeScript "${finalAttrs.name}-test" checkPhase}"
-      '';
-
-      inherit strictDeps __structuredAttrs;
-    };
-}
diff --git a/pkgs/shells/fish/plugins/clownfish.nix b/pkgs/shells/fish/plugins/clownfish.nix
deleted file mode 100644
index 79345f73687e..000000000000
--- a/pkgs/shells/fish/plugins/clownfish.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin {
-  pname = "clownfish";
-  version = "0-unstable-2021-01-17";
-
-  src = fetchFromGitHub {
-    owner = "IlanCosman";
-    repo = "clownfish";
-    rev = "a0db28d8280d05561b8f48c0465480725feeca4c";
-    hash = "sha256-S/UeBID+3Jix0i/qo645WjkC6uZ3bYQK7N7Ulv2MuxM=";
-  };
-
-  meta = {
-    description = "Fish function to mock the behaviour of commands";
-    homepage = "https://github.com/IlanCosman/clownfish";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ euxane ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/colored-man-pages.nix b/pkgs/shells/fish/plugins/colored-man-pages.nix
deleted file mode 100644
index 4ba126afcfec..000000000000
--- a/pkgs/shells/fish/plugins/colored-man-pages.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin {
-  pname = "colored-man-pages";
-  version = "0-unstable-2022-04-30";
-
-  src = fetchFromGitHub {
-    owner = "patrickf1";
-    repo = "colored_man_pages.fish";
-    rev = "f885c2507128b70d6c41b043070a8f399988bc7a";
-    hash = "sha256-ii9gdBPlC1/P1N9xJzqomrkyDqIdTg+iCg0mwNVq2EU=";
-  };
-
-  meta = {
-    description = "Fish shell plugin to colorize man pages";
-    homepage = "https://github.com/PatrickF1/colored_man_pages.fish";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.jocelynthode ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
deleted file mode 100644
index cc62f7e0adff..000000000000
--- a/pkgs/shells/fish/plugins/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  newScope,
-  config,
-}:
-
-lib.makeScope newScope (
-  self:
-  with self;
-  {
-    ai = callPackage ./ai.nix { };
-
-    async-prompt = callPackage ./async-prompt.nix { };
-
-    autopair = callPackage ./autopair.nix { };
-
-    aws = callPackage ./aws.nix { };
-
-    bang-bang = callPackage ./bang-bang.nix { };
-
-    bobthefish = callPackage ./bobthefish.nix { };
-
-    bobthefisher = callPackage ./bobthefisher.nix { };
-
-    buildFishPlugin = callPackage ./build-fish-plugin.nix { };
-
-    colored-man-pages = callPackage ./colored-man-pages.nix { };
-
-    clownfish = callPackage ./clownfish.nix { };
-
-    bass = callPackage ./bass.nix { };
-
-    done = callPackage ./done.nix { };
-
-    exercism-cli-fish-wrapper = callPackage ./exercism-cli-fish-wrapper.nix { };
-
-    fifc = callPackage ./fifc.nix { };
-
-    fishbang = callPackage ./fishbang.nix { };
-
-    fish-bd = callPackage ./fish-bd.nix { };
-
-    # Fishtape 2.x and 3.x aren't compatible,
-    # but both versions are used in the tests of different other plugins.
-    fishtape = callPackage ./fishtape.nix { };
-    fishtape_3 = callPackage ./fishtape_3.nix { };
-
-    fish-you-should-use = callPackage ./fish-you-should-use.nix { };
-
-    foreign-env = callPackage ./foreign-env { };
-
-    forgit = callPackage ./forgit.nix { };
-
-    fzf = callPackage ./fzf.nix { };
-
-    fzf-fish = callPackage ./fzf-fish.nix { };
-
-    github-copilot-cli-fish = callPackage ./github-copilot-cli-fish.nix { };
-
-    git-abbr = callPackage ./git-abbr.nix { };
-
-    grc = callPackage ./grc.nix { };
-
-    gruvbox = callPackage ./gruvbox.nix { };
-
-    humantime-fish = callPackage ./humantime-fish.nix { };
-
-    hydro = callPackage ./hydro.nix { };
-
-    macos = callPackage ./macos.nix { };
-
-    nvm = callPackage ./nvm.nix { };
-
-    pisces = callPackage ./pisces.nix { };
-
-    plugin-git = callPackage ./plugin-git.nix { };
-
-    plugin-sudope = callPackage ./plugin-sudope.nix { };
-
-    puffer = callPackage ./puffer.nix { };
-
-    pure = callPackage ./pure.nix { };
-
-    sdkman-for-fish = callPackage ./sdkman-for-fish.nix { };
-
-    spark = callPackage ./spark.nix { };
-
-    sponge = callPackage ./sponge.nix { };
-
-    tide = callPackage ./tide.nix { };
-
-    transient-fish = callPackage ./transient-fish.nix { };
-
-    wakatime-fish = callPackage ./wakatime-fish.nix { };
-
-    z = callPackage ./z.nix { };
-  }
-  // lib.optionalAttrs config.allowAliases {
-    autopair-fish = self.autopair; # Added 2023-03-10
-  }
-)
diff --git a/pkgs/shells/fish/plugins/done.nix b/pkgs/shells/fish/plugins/done.nix
deleted file mode 100644
index 1d5eb0d00a25..000000000000
--- a/pkgs/shells/fish/plugins/done.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  fishtape,
-  jq,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "done";
-  version = "1.21.1";
-
-  src = fetchFromGitHub {
-    owner = "franciscolourenco";
-    repo = "done";
-    rev = finalAttrs.version;
-    hash = "sha256-GZ1ZpcaEfbcex6XvxOFJDJqoD9C5out0W4bkkn768r0=";
-  };
-
-  postPatch = ''
-    substituteInPlace conf.d/done.fish \
-      --replace-fail " jq " " ${lib.getExe jq} " \
-      --replace-fail "and type -q jq" "and type -q ${lib.getExe jq}"
-  '';
-
-  checkPlugins = [ fishtape ];
-  checkPhase = ''
-    fishtape test/done.fish
-  '';
-
-  meta = {
-    description = "Automatically receive notifications when long processes finish";
-    homepage = "https://github.com/franciscolourenco/done";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      malo
-      rexies
-    ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix b/pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix
deleted file mode 100644
index 6437ab515eb9..000000000000
--- a/pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  unstableGitUpdater,
-}:
-buildFishPlugin {
-  pname = "exercism-cli-fish-wrapper";
-  version = "0-unstable-2026-09-29";
-
-  src = fetchFromGitHub {
-    owner = "glennj";
-    repo = "exercism-cli-fish-wrapper";
-    rev = "36cf30be3fa00a69382d00af514ff3222626394f";
-    hash = "sha256-51mC2IOwSvH6QZpYNfpp2DofN69JRxDZjSXfzNM1Qm0=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Fish wrapper for the Exercism CLI";
-    homepage = "https://github.com/glennj/exercism-cli-fish-wrapper";
-    license = lib.licenses.unfree; # No upstream license
-    maintainers = with lib.maintainers; [ anomalocaris ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/fifc.nix b/pkgs/shells/fish/plugins/fifc.nix
deleted file mode 100644
index d3735905ed2a..000000000000
--- a/pkgs/shells/fish/plugins/fifc.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "fifc";
-  version = "0.3.4";
-
-  src = fetchFromGitHub {
-    owner = "gazorby";
-    repo = "fifc";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-huBcOdjiRztGyqcMX4vnrr8lLjtWBcCYvBLXr1JNNQs=";
-  };
-
-  meta = {
-    description = "Fzf powers on top of fish completion engine and allows customizable completion rules";
-    homepage = "https://github.com/gazorby/fifc";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hmajid2301 ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/fish-bd.nix b/pkgs/shells/fish/plugins/fish-bd.nix
deleted file mode 100644
index 8f2ff58a5cfe..000000000000
--- a/pkgs/shells/fish/plugins/fish-bd.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  gitUpdater,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "fish-bd";
-  version = "1.3.3";
-
-  src = fetchFromGitHub {
-    owner = "0rax";
-    repo = "fish-bd";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-GeWjoakXa0t2TsMC/wpLEmsSVGhHFhBVK3v9eyQdzv0=";
-  };
-
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  meta = {
-    description = "Fish plugin to quickly go back to a parent directory up in your current working directory tree";
-    homepage = "https://github.com/0rax/fish-bd";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ anomalocaris ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/fish-you-should-use.nix b/pkgs/shells/fish/plugins/fish-you-should-use.nix
deleted file mode 100644
index 96c2e07447f3..000000000000
--- a/pkgs/shells/fish/plugins/fish-you-should-use.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  unstableGitUpdater,
-}:
-buildFishPlugin {
-  pname = "fish-you-should-use";
-  version = "0-unstable-2022-02-13";
-
-  src = fetchFromGitHub {
-    owner = "paysonwallach";
-    repo = "fish-you-should-use";
-    rev = "a332823512c0b51e71516ebb8341db0528c87926";
-    hash = "sha256-MmGDFTgxEFgHdX95OjH3jKsVG1hdwo6bRht+Lvvqe5Y=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Fish plugin that reminds you to use your aliases";
-    homepage = "https://github.com/paysonwallach/fish-you-should-use";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ anomalocaris ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/fishbang.nix b/pkgs/shells/fish/plugins/fishbang.nix
deleted file mode 100644
index 0efced780dca..000000000000
--- a/pkgs/shells/fish/plugins/fishbang.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin {
-  pname = "fishbang";
-  version = "0-unstable-2025-01-10";
-
-  src = fetchFromGitHub {
-    owner = "BrewingWeasel";
-    repo = "fishbang";
-    rev = "f8d2721ac5508dbda54a666ebf12f1492c478277";
-    hash = "sha256-VHtjt3Xobvs0DTXJ1mFU8i84EEsNQv3yqbhjs7c1mNE=";
-  };
-
-  meta = {
-    description = "Bash bang commands for fish";
-    homepage = "https://github.com/BrewingWeasel/fishbang";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.marcel ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/fishtape.nix b/pkgs/shells/fish/plugins/fishtape.nix
deleted file mode 100644
index 33266f0f317a..000000000000
--- a/pkgs/shells/fish/plugins/fishtape.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "fishtape";
-  version = "2.1.3";
-
-  src = fetchFromGitHub {
-    owner = "jorgebucaran";
-    repo = "fishtape";
-    tag = finalAttrs.version;
-    hash = "sha256-bYo7AQx+xBHwowaRHgiaXuONlMQ1Mm578Q9CLTT0rDc=";
-  };
-
-  checkFunctionDirs = [ "./" ]; # fishtape is introspective
-  checkPhase = ''
-    rm test/tty.fish  # test expects a tty
-    fishtape test/*.fish
-  '';
-
-  preInstall = ''
-    # move the function script in the proper sub-directory
-    mkdir functions
-    mv fishtape.fish functions/
-  '';
-
-  meta = {
-    description = "TAP-based test runner for Fish";
-    homepage = "https://github.com/jorgebucaran/fishtape";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ euxane ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/fishtape_3.nix b/pkgs/shells/fish/plugins/fishtape_3.nix
deleted file mode 100644
index cdad2a233e20..000000000000
--- a/pkgs/shells/fish/plugins/fishtape_3.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "fishtape";
-  version = "3.0.1";
-
-  src = fetchFromGitHub {
-    owner = "jorgebucaran";
-    repo = "fishtape";
-    tag = finalAttrs.version;
-    hash = "sha256-Sp2IarJe2SVBH1pD7pdDnXrndG4h3b5G4f3SMBceShw=";
-  };
-
-  checkFunctionDirs = [ "./functions" ]; # fishtape is introspective
-  checkPhase = ''
-    fishtape tests/*.fish
-  '';
-
-  meta = {
-    description = "100% pure-Fish test runner";
-    homepage = "https://github.com/jorgebucaran/fishtape";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ euxane ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/foreign-env/default.nix b/pkgs/shells/fish/plugins/foreign-env/default.nix
deleted file mode 100644
index e19dd23c8d99..000000000000
--- a/pkgs/shells/fish/plugins/foreign-env/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  bash,
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin {
-  pname = "foreign-env";
-  version = "0-unstable-2023-08-23";
-
-  src = fetchFromGitHub {
-    owner = "oh-my-fish";
-    repo = "plugin-foreign-env";
-    rev = "7f0cf099ae1e1e4ab38f46350ed6757d54471de7";
-    hash = "sha256-4+k5rSoxkTtYFh/lEjhRkVYa2S4KEzJ/IJbyJl+rJjQ=";
-  };
-
-  preInstall = ''
-    sed -i -e "s|bash|${lib.getExe bash}|" functions/fenv.main.fish
-  '';
-
-  meta = {
-    description = "Foreign environment interface for Fish shell";
-    homepage = "https://github.com/oh-my-fish/plugin-foreign-env";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      jgillich
-      prince213
-    ];
-    platforms = with lib.platforms; unix;
-  };
-}
diff --git a/pkgs/shells/fish/plugins/forgit.nix b/pkgs/shells/fish/plugins/forgit.nix
deleted file mode 100644
index f57b410846d7..000000000000
--- a/pkgs/shells/fish/plugins/forgit.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  bashNonInteractive,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "forgit";
-  version = "26.11.0";
-
-  src = fetchFromGitHub {
-    owner = "wfxr";
-    repo = "forgit";
-    tag = finalAttrs.version;
-    hash = "sha256-XjGNq7ezjX6xPTS0p/1b0An9fFGn3Xm+4ojuq2EZf1I=";
-  };
-
-  buildInputs = [
-    bashNonInteractive
-  ];
-
-  postInstall = ''
-    cp -r bin $out/share/fish/vendor_conf.d/
-  '';
-
-  meta = {
-    description = "Utility tool powered by fzf for using git interactively";
-    homepage = "https://github.com/wfxr/forgit";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ happysalada ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/fzf-fish.nix b/pkgs/shells/fish/plugins/fzf-fish.nix
deleted file mode 100644
index e5b6c9d7355f..000000000000
--- a/pkgs/shells/fish/plugins/fzf-fish.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  pkgs,
-  buildFishPlugin,
-  fetchFromGitHub,
-  fd,
-  unixtools,
-  procps,
-  clownfish,
-  fishtape_3,
-}:
-let
-  # we want `pkgs.fzf`, not `fishPlugins.fzf`
-  inherit (pkgs) fzf;
-in
-buildFishPlugin (finalAttrs: {
-  pname = "fzf.fish";
-  version = "11.0";
-
-  src = fetchFromGitHub {
-    owner = "PatrickF1";
-    repo = "fzf.fish";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-H7HgYT+okuVXo2SinrSs+hxAKCn4Q4su7oMbebKd/7s=";
-  };
-
-  nativeCheckInputs = [
-    fzf
-    fd
-    unixtools.script
-    procps
-  ];
-  checkPlugins = [
-    clownfish
-    fishtape_3
-  ];
-  checkFunctionDirs = [ "./functions" ];
-  checkPhase = ''
-    # Disable git tests which inspect the project's git repo, which isn't
-    # possible since we strip the impure .git from our build input
-    rm -r tests/*git*
-    rm -r tests/preview_changed_file/modified_path_with_spaces.fish
-    rm -r tests/preview_changed_file/renamed_path_modifications.fish
-
-    # Disable tests that are failing, probably because of our wrappers
-    rm -r tests/configure_bindings
-    rm -r tests/search_variables
-
-    # Disable tests that are failing, because there is not 'rev' command
-    rm tests/preview_file/custom_file_preview.fish
-  ''
-  + (
-    if stdenv.hostPlatform.isDarwin then
-      ''script /dev/null fish -c "fishtape tests/*/*.fish"''
-    else
-      ''script -c 'fish -c "fishtape tests/*/*.fish"' ''
-  );
-
-  meta = {
-    description = "Augment your fish command line with fzf key bindings";
-    homepage = "https://github.com/PatrickF1/fzf.fish";
-    changelog = "https://github.com/PatrickF1/fzf.fish/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      euxane
-      natsukium
-    ];
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/shells/fish/plugins/fzf.nix b/pkgs/shells/fish/plugins/fzf.nix
deleted file mode 100644
index 42f8d186531c..000000000000
--- a/pkgs/shells/fish/plugins/fzf.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin {
-  pname = "fzf";
-  version = "0.16.6-unstable-2021-05-12";
-
-  src = fetchFromGitHub {
-    owner = "jethrokuan";
-    repo = "fzf";
-    rev = "479fa67d7439b23095e01b64987ae79a91a4e283";
-    hash = "sha256-28QW/WTLckR4lEfHv6dSotwkAKpNJFCShxmKFGQQ1Ew=";
-  };
-
-  meta = {
-    description = "Ef-fish-ient fish keybindings for fzf";
-    homepage = "https://github.com/jethrokuan/fzf";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Scrumplex ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/git-abbr.nix b/pkgs/shells/fish/plugins/git-abbr.nix
deleted file mode 100644
index c9a0d588c0e4..000000000000
--- a/pkgs/shells/fish/plugins/git-abbr.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin {
-  pname = "fish-git-abbr";
-  version = "0.2.1-unstable-2023-06-19";
-
-  src = fetchFromGitHub {
-    owner = "lewisacidic";
-    repo = "fish-git-abbr";
-    rev = "dc590a5b9d9d2095f95f7d90608b48e55bea0b0e";
-    hash = "sha256-6z3Wr2t8CP85xVEp6UCYaM2KC9PX4MDyx19f/wjHkb0=";
-  };
-
-  meta = {
-    description = "Abbreviations for git for the fish shell 🐟";
-    homepage = "https://github.com/lewisacidic/fish-git-abbr";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hmajid2301 ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/github-copilot-cli-fish.nix b/pkgs/shells/fish/plugins/github-copilot-cli-fish.nix
deleted file mode 100644
index 83af2eabbd50..000000000000
--- a/pkgs/shells/fish/plugins/github-copilot-cli-fish.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "github-copilot-cli.fish";
-  version = "0.1.33.1";
-
-  src = fetchFromGitHub {
-    owner = "z11i";
-    repo = "github-copilot-cli.fish";
-    tag = finalAttrs.version;
-    hash = "sha256-CFXbeO0euC/UtvQV0KCz4WQfdJgsuXKPM6M9oaw7hvg=";
-  };
-
-  meta = {
-    description = "GitHub Copilot CLI aliases for Fish Shell";
-    homepage = "https://github.com/z11i/github-copilot-cli.fish";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.malo ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/grc.nix b/pkgs/shells/fish/plugins/grc.nix
deleted file mode 100644
index fc88e4c41707..000000000000
--- a/pkgs/shells/fish/plugins/grc.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin {
-  pname = "grc";
-  version = "0-unstable-2022-05-24";
-
-  src = fetchFromGitHub {
-    owner = "oh-my-fish";
-    repo = "plugin-grc";
-    rev = "61de7a8a0d7bda3234f8703d6e07c671992eb079";
-    hash = "sha256-NQa12L0zlEz2EJjMDhWUhw5cz/zcFokjuCK5ZofTn+Q=";
-  };
-
-  postInstall = ''
-    cp conf.d/executables $out/share/fish/vendor_conf.d/
-  '';
-
-  meta = {
-    description = "Grc Colourizer for some commands on Fish shell";
-    homepage = "https://github.com/oh-my-fish/plugin-grc";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ onny ];
-    platforms = with lib.platforms; unix;
-  };
-}
diff --git a/pkgs/shells/fish/plugins/gruvbox.nix b/pkgs/shells/fish/plugins/gruvbox.nix
deleted file mode 100644
index c4822659f699..000000000000
--- a/pkgs/shells/fish/plugins/gruvbox.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin {
-  pname = "gruvbox";
-  version = "0-unstable-2021-10-12";
-  src = fetchFromGitHub {
-    owner = "jomik";
-    repo = "fish-gruvbox";
-    rev = "80a6f3a7b31beb6f087b0c56cbf3470204759d1c";
-    hash = "sha256-vL2/Nm9Z9cdaptx8sJqbX5AnRtfd68x4ZKWdQk5Cngo=";
-  };
-  meta = {
-    description = "Gruvbox theme for fish shell";
-    homepage = "https://github.com/Jomik/fish-gruvbox";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ msladecek ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/humantime-fish.nix b/pkgs/shells/fish/plugins/humantime-fish.nix
deleted file mode 100644
index c9a173e571af..000000000000
--- a/pkgs/shells/fish/plugins/humantime-fish.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  fishtape,
-}:
-buildFishPlugin {
-  pname = "humantime-fish";
-  version = "1.0.0-unstable-2022-04-08";
-
-  src = fetchFromGitHub {
-    owner = "jorgebucaran";
-    repo = "humantime.fish";
-    rev = "53b2adb4c6aff0da569c931a3cc006efcd0e7219";
-    hash = "sha256-792rPsf2WDIYcP8gn6TbHh9RZvskfOAL/oKfpilaLh0=";
-  };
-
-  checkPlugins = [ fishtape ];
-  checkPhase = ''
-    fishtape tests/humantime.fish
-  '';
-
-  meta = {
-    description = "Turn milliseconds into a human-readable string in Fish";
-    homepage = "https://github.com/jorgebucaran/humantime.fish";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Scrumplex ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/hydro.nix b/pkgs/shells/fish/plugins/hydro.nix
deleted file mode 100644
index 11a956e4e001..000000000000
--- a/pkgs/shells/fish/plugins/hydro.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  unstableGitUpdater,
-}:
-
-buildFishPlugin {
-  pname = "hydro";
-  version = "0-unstable-2026-02-24";
-
-  src = fetchFromGitHub {
-    owner = "jorgebucaran";
-    repo = "hydro";
-    rev = "f130b55ee3eaf099eccf588e2a62e5447068d120";
-    hash = "sha256-Dfq974KpD1mtQKznIlkXfZfDnSF/4MfLTA18Ak0LADE=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Ultra-pure, lag-free prompt with async Git status";
-    homepage = "https://github.com/jorgebucaran/hydro";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ higherorderlogic ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/macos.nix b/pkgs/shells/fish/plugins/macos.nix
deleted file mode 100644
index 6aae18baa20e..000000000000
--- a/pkgs/shells/fish/plugins/macos.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "macos";
-  version = "7.3.0";
-
-  src = fetchFromGitHub {
-    owner = "halostatue";
-    repo = "fish-macos";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-VKJp+7YzqHMNniWs4aGq0gR11mPJU4gPIEgUPhdfA30=";
-  };
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "MacOS functions for Fish";
-    homepage = "https://github.com/halostatue/fish-macos";
-    changelog = "https://github.com/halostatue/fish-macos/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.samasaur ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/nvm.nix b/pkgs/shells/fish/plugins/nvm.nix
deleted file mode 100644
index f93482bd6a6a..000000000000
--- a/pkgs/shells/fish/plugins/nvm.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  buildFishPlugin,
-  fetchFromGitHub,
-  lib,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "nvm";
-  version = "2.2.18";
-  src = fetchFromGitHub {
-    owner = "jorgebucaran";
-    repo = "nvm.fish";
-    tag = finalAttrs.version;
-    hash = "sha256-u3qhoYBDZ0zBHbD+arDxLMM8XoLQlNI+S84wnM3nDzg=";
-  };
-
-  meta = {
-    description = "Node.js version manager you'll adore, crafted just for Fish";
-    homepage = "https://github.com/jorgebucaran/nvm.fish";
-    changelog = "https://github.com/jorgebucaran/nvm.fish/releases/tag/${finalAttrs.version}/CHANGELOG.md";
-    downloadPage = "https://github.com/jorgebucaran/nvm.fish/releases";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pta2002 ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/pisces.nix b/pkgs/shells/fish/plugins/pisces.nix
deleted file mode 100644
index f94e7922daf2..000000000000
--- a/pkgs/shells/fish/plugins/pisces.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "pisces";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "laughedelic";
-    repo = "pisces";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Oou2IeNNAqR00ZT3bss/DbhrJjGeMsn9dBBYhgdafBw=";
-  };
-
-  meta = {
-    description = "Paired symbols in the command line";
-    homepage = "https://github.com/laughedelic/pisces";
-    license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ vanilla ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/plugin-git.nix b/pkgs/shells/fish/plugins/plugin-git.nix
deleted file mode 100644
index ad64be7edb63..000000000000
--- a/pkgs/shells/fish/plugins/plugin-git.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "plugin-git";
-  version = "0.4";
-
-  src = fetchFromGitHub {
-    owner = "jhillyerd";
-    repo = "plugin-git";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-2+CX9ZGNkois7h3m30VG19Cf4ykRdoiPpEVxJMk75I4=";
-  };
-
-  meta = {
-    description = "Git plugin for fish (similar to oh-my-zsh git)";
-    homepage = "https://github.com/jhillyerd/plugin-git";
-    changelog = "https://github.com/jhillyerd/plugin-git/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      GaetanLepage
-      unsolvedcypher
-    ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/plugin-sudope.nix b/pkgs/shells/fish/plugins/plugin-sudope.nix
deleted file mode 100644
index 58907dc9c2af..000000000000
--- a/pkgs/shells/fish/plugins/plugin-sudope.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  unstableGitUpdater,
-}:
-buildFishPlugin {
-  pname = "plugin-sudope";
-  version = "0-unstable-2025-09-16";
-
-  src = fetchFromGitHub {
-    owner = "oh-my-fish";
-    repo = "plugin-sudope";
-    rev = "4ad91e49329811939c3a09221a95e620c3964b17";
-    hash = "sha256-OsgThGY/tGF/XBQFyXTY9qYf50B01wEH93lqWEAxZPY=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Fish plugin to quickly put 'sudo' in your command";
-    homepage = "https://github.com/oh-my-fish/plugin-sudope";
-    license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ anomalocaris ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/puffer.nix b/pkgs/shells/fish/plugins/puffer.nix
deleted file mode 100644
index a019f8086be2..000000000000
--- a/pkgs/shells/fish/plugins/puffer.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "puffer";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "nickeb96";
-    repo = "puffer-fish";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-MdeegvBu/AqvaMu0g1UHKBvfb6SHUiTUiA62h87r/Xg=";
-  };
-
-  meta = {
-    description = "Text Expansions for Fish";
-    homepage = "https://github.com/nickeb96/puffer-fish";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ quantenzitrone ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/pure.nix b/pkgs/shells/fish/plugins/pure.nix
deleted file mode 100644
index 71e1d46c0740..000000000000
--- a/pkgs/shells/fish/plugins/pure.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  git,
-  fishtape_3,
-  nix-update-script,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "pure";
-  version = "4.19.0";
-
-  src = fetchFromGitHub {
-    owner = "pure-fish";
-    repo = "pure";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-8rxCmKu1pvBMm+/Ski7q3ikNnnX3gAqQ0jo0f2mIXrI=";
-  };
-
-  nativeCheckInputs = [ git ];
-  checkPlugins = [ fishtape_3 ];
-  checkPhase = ''
-    rm tests/pure_tools_installer.test.fish
-    rm tests/_pure_uninstall.test.fish
-
-    fishtape tests/*.test.fish
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Pretty, minimal and fast Fish prompt, ported from zsh";
-    homepage = "https://github.com/pure-fish/pure";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ euxane ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/sdkman-for-fish.nix b/pkgs/shells/fish/plugins/sdkman-for-fish.nix
deleted file mode 100644
index 9e93f7d996df..000000000000
--- a/pkgs/shells/fish/plugins/sdkman-for-fish.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "sdkman-for-fish";
-  version = "2.1.0";
-
-  src = fetchFromGitHub {
-    owner = "reitzig";
-    repo = "sdkman-for-fish";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-7cgyR3hQ30Jv+9lJS5qaBvSaI/0YVT8xPXlUhDBTdFc=";
-  };
-
-  meta = {
-    description = "Adds support for SDKMAN! to fish";
-    homepage = "https://github.com/reitzig/sdkman-for-fish";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ giorgiga ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/spark.nix b/pkgs/shells/fish/plugins/spark.nix
deleted file mode 100644
index 818536596f3f..000000000000
--- a/pkgs/shells/fish/plugins/spark.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-let
-  self = buildFishPlugin {
-    pname = "spark";
-    version = "1.2.0";
-
-    src = fetchFromGitHub {
-      owner = "jorgebucaran";
-      repo = "spark.fish";
-      tag = self.version;
-      hash = "sha256-AIFj7lz+QnqXGMBCfLucVwoBR3dcT0sLNPrQxA5qTuU=";
-    };
-
-    meta = {
-      description = "Sparklines for Fish";
-      homepage = "https://github.com/jorgebucaran/spark.fish";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ theobori ];
-    };
-  };
-in
-self
diff --git a/pkgs/shells/fish/plugins/sponge.nix b/pkgs/shells/fish/plugins/sponge.nix
deleted file mode 100644
index aacfeb7144f3..000000000000
--- a/pkgs/shells/fish/plugins/sponge.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "sponge";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "meaningful-ooo";
-    repo = "sponge";
-    tag = finalAttrs.version;
-    hash = "sha256-MdcZUDRtNJdiyo2l9o5ma7nAX84xEJbGFhAVhK+Zm1w=";
-  };
-
-  meta = {
-    description = "Keeps your fish shell history clean from typos, incorrectly used commands and everything you don't want to store due to privacy reasons";
-    homepage = "https://github.com/meaningful-ooo/sponge";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ quantenzitrone ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/tide.nix b/pkgs/shells/fish/plugins/tide.nix
deleted file mode 100644
index d1c4da650eed..000000000000
--- a/pkgs/shells/fish/plugins/tide.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-# Due to a quirk in tide breaking wrapFish, we need to add additional commands in the config.fish
-# Refer to the following comment to get you setup: https://github.com/NixOS/nixpkgs/pull/201646#issuecomment-1320893716
-buildFishPlugin (finalAttrs: {
-  pname = "tide";
-  version = "6.2.1";
-
-  src = fetchFromGitHub {
-    owner = "IlanCosman";
-    repo = "tide";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-IK4xXwZOYq81NDWlxdPN+HJ8ixnrn2iIAtQYOM8ZMKQ=";
-  };
-
-  #buildFishplugin will only move the .fish files, but tide has a tide configure function
-  postInstall = ''
-    cp -R functions/tide $out/share/fish/vendor_functions.d/
-  '';
-
-  meta = {
-    description = "Ultimate Fish prompt";
-    homepage = "https://github.com/IlanCosman/tide";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.jocelynthode ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/transient-fish.nix b/pkgs/shells/fish/plugins/transient-fish.nix
deleted file mode 100644
index e075197c2a7f..000000000000
--- a/pkgs/shells/fish/plugins/transient-fish.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin {
-  pname = "transient-fish";
-  version = "0-unstable-2024-03-10";
-
-  src = fetchFromGitHub {
-    owner = "zzhaolei";
-    repo = "transient.fish";
-    rev = "be0093f1799462a93953e69896496dee4d063fd6";
-    hash = "sha256-rEkCimnkxcydKRI2y4DxEM7FD7F2/cGTZJN2Edq/Acc=";
-  };
-
-  meta = {
-    description = "Fish plugin to enable a transient prompt";
-    homepage = "https://github.com/zzhaolei/transient.fish";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ iynaix ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/wakatime-fish.nix b/pkgs/shells/fish/plugins/wakatime-fish.nix
deleted file mode 100644
index 8456e8c69c45..000000000000
--- a/pkgs/shells/fish/plugins/wakatime-fish.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  wakatime-cli,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin (finalAttrs: {
-  pname = "wakatime-fish";
-  version = "0.0.6";
-
-  src = fetchFromGitHub {
-    owner = "ik11235";
-    repo = "wakatime.fish";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Hsr69n4fCvPc64NztgaBZQuR0znkzlL8Uotw9Jf2S1o=";
-  };
-
-  preFixup = ''
-    substituteInPlace $out/share/fish/vendor_conf.d/wakatime.fish \
-      --replace-fail "if type -p wakatime" "if type -p ${lib.getExe wakatime-cli}" \
-      --replace-fail "(type -p wakatime)" "${lib.getExe wakatime-cli}"
-  '';
-
-  meta = {
-    description = "Fish plugin for wakatime";
-    homepage = "https://github.com/ik11235/wakatime.fish";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ocfox ];
-  };
-})
diff --git a/pkgs/shells/fish/plugins/z.nix b/pkgs/shells/fish/plugins/z.nix
deleted file mode 100644
index 328f8120d31a..000000000000
--- a/pkgs/shells/fish/plugins/z.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin {
-  pname = "z";
-  version = "0-unstable-2022-04-08";
-
-  src = fetchFromGitHub {
-    owner = "jethrokuan";
-    repo = "z";
-    rev = "85f863f20f24faf675827fb00f3a4e15c7838d76";
-    hash = "sha256-+FUBM7CodtZrYKqU542fQD+ZDGrd2438trKM0tIESs0=";
-  };
-
-  meta = {
-    description = "Pure-fish z directory jumping";
-    homepage = "https://github.com/jethrokuan/z";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Scrumplex ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7aff3bab81ca..747a05d83c61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2725,8 +2725,6 @@ with pkgs;
 
   wrapFish = callPackage ../shells/fish/wrapper.nix { };
 
-  fishPlugins = recurseIntoAttrs (callPackage ../shells/fish/plugins { });
-
   powerline = with python3Packages; toPythonApplication powerline;
 
   ### DEVELOPMENT / COMPILERS
