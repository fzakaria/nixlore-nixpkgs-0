From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fishPlugins: move to nested pkgs/by-name
Date: Sat, 24 Jan 2026 19:00:39 +0000
Message-ID: <483432.patch.fbab32a04767@nixpkgs.nixlore.dev>
In-Reply-To: <483432@nixpkgs.nixlore.dev>
References: <483432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483432/commits/fbab32a04767d7895d1f0ce44026f0b93223e95b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aliases are currently not implemented
---
 pkgs/by-name/fi/fishPlugins/.packageset       |  0
 pkgs/by-name/fi/fishPlugins/_z/z/package.nix  | 23 +++++
 pkgs/by-name/fi/fishPlugins/aliases.nix       |  5 +
 .../fishPlugins/as/async-prompt/package.nix   | 24 +++++
 .../fi/fishPlugins/au/autopair/package.nix    | 26 +++++
 .../by-name/fi/fishPlugins/aw/aws/package.nix | 23 +++++
 .../fi/fishPlugins/ba/bang-bang/package.nix   | 23 +++++
 .../fi/fishPlugins/ba/bass/package.nix        | 34 +++++++
 .../fi/fishPlugins/bo/bobthefish/package.nix  | 23 +++++
 .../fishPlugins/bo/bobthefisher/package.nix   | 23 +++++
 .../bu/buildFishPlugin/package.nix            | 86 ++++++++++++++++
 .../fi/fishPlugins/cl/clownfish/package.nix   | 24 +++++
 .../co/colored-man-pages/package.nix          | 24 +++++
 .../fi/fishPlugins/do/done/package.nix        | 30 ++++++
 .../ex/exercism-cli-fish-wrapper/package.nix  | 26 +++++
 .../fi/fishPlugins/fi/fifc/package.nix        | 23 +++++
 .../fi/fishPlugins/fi/fish-bd/package.nix     | 26 +++++
 .../fi/fish-you-should-use/package.nix        | 26 +++++
 .../fi/fishPlugins/fi/fishbang/package.nix    | 24 +++++
 .../fi/fishPlugins/fi/fishtape/package.nix    | 36 +++++++
 .../fi/fishPlugins/fi/fishtape_3/package.nix  | 29 ++++++
 .../fi/fishPlugins/fo/foreign-env/package.nix | 32 ++++++
 .../fi/fishPlugins/fo/forgit/package.nix      | 28 ++++++
 .../fi/fishPlugins/fz/fzf-fish/package.nix    | 71 +++++++++++++
 .../by-name/fi/fishPlugins/fz/fzf/package.nix | 23 +++++
 .../fi/fishPlugins/gi/git-abbr/package.nix    | 23 +++++
 .../gi/github-copilot-cli-fish/package.nix    | 24 +++++
 .../by-name/fi/fishPlugins/gr/grc/package.nix | 28 ++++++
 .../fi/fishPlugins/gr/gruvbox/package.nix     | 21 ++++
 .../fishPlugins/hu/humantime-fish/package.nix | 29 ++++++
 .../fi/fishPlugins/hy/hydro/package.nix       | 24 +++++
 .../fi/fishPlugins/ma/macos/package.nix       | 28 ++++++
 .../by-name/fi/fishPlugins/nv/nvm/package.nix | 24 +++++
 .../fi/fishPlugins/pi/pisces/package.nix      | 24 +++++
 .../fi/fishPlugins/pl/plugin-git/package.nix  | 28 ++++++
 .../fishPlugins/pl/plugin-sudope/package.nix  | 26 +++++
 .../fi/fishPlugins/pu/puffer/package.nix      | 24 +++++
 .../fi/fishPlugins/pu/pure/package.nix        | 35 +++++++
 .../sd/sdkman-for-fish/package.nix            | 24 +++++
 .../fi/fishPlugins/sp/spark/package.nix       | 26 +++++
 .../fi/fishPlugins/sp/sponge/package.nix      | 24 +++++
 .../fi/fishPlugins/ti/tide/package.nix        | 31 ++++++
 .../fishPlugins/tr/transient-fish/package.nix | 23 +++++
 .../fishPlugins/wa/wakatime-fish/package.nix  | 31 ++++++
 pkgs/shells/fish/plugins/async-prompt.nix     | 24 -----
 pkgs/shells/fish/plugins/autopair.nix         | 26 -----
 pkgs/shells/fish/plugins/aws.nix              | 23 -----
 pkgs/shells/fish/plugins/bang-bang.nix        | 23 -----
 pkgs/shells/fish/plugins/bass.nix             | 34 -------
 pkgs/shells/fish/plugins/bobthefish.nix       | 23 -----
 pkgs/shells/fish/plugins/bobthefisher.nix     | 23 -----
 .../shells/fish/plugins/build-fish-plugin.nix | 86 ----------------
 pkgs/shells/fish/plugins/clownfish.nix        | 24 -----
 .../shells/fish/plugins/colored-man-pages.nix | 24 -----
 pkgs/shells/fish/plugins/default.nix          | 99 -------------------
 pkgs/shells/fish/plugins/done.nix             | 30 ------
 .../plugins/exercism-cli-fish-wrapper.nix     | 26 -----
 pkgs/shells/fish/plugins/fifc.nix             | 23 -----
 pkgs/shells/fish/plugins/fish-bd.nix          | 26 -----
 .../fish/plugins/fish-you-should-use.nix      | 26 -----
 pkgs/shells/fish/plugins/fishbang.nix         | 24 -----
 pkgs/shells/fish/plugins/fishtape.nix         | 36 -------
 pkgs/shells/fish/plugins/fishtape_3.nix       | 29 ------
 .../fish/plugins/foreign-env/default.nix      | 32 ------
 pkgs/shells/fish/plugins/forgit.nix           | 28 ------
 pkgs/shells/fish/plugins/fzf-fish.nix         | 71 -------------
 pkgs/shells/fish/plugins/fzf.nix              | 23 -----
 pkgs/shells/fish/plugins/git-abbr.nix         | 23 -----
 .../fish/plugins/github-copilot-cli-fish.nix  | 24 -----
 pkgs/shells/fish/plugins/grc.nix              | 28 ------
 pkgs/shells/fish/plugins/gruvbox.nix          | 21 ----
 pkgs/shells/fish/plugins/humantime-fish.nix   | 29 ------
 pkgs/shells/fish/plugins/hydro.nix            | 24 -----
 pkgs/shells/fish/plugins/macos.nix            | 28 ------
 pkgs/shells/fish/plugins/nvm.nix              | 24 -----
 pkgs/shells/fish/plugins/pisces.nix           | 24 -----
 pkgs/shells/fish/plugins/plugin-git.nix       | 28 ------
 pkgs/shells/fish/plugins/plugin-sudope.nix    | 26 -----
 pkgs/shells/fish/plugins/puffer.nix           | 24 -----
 pkgs/shells/fish/plugins/pure.nix             | 35 -------
 pkgs/shells/fish/plugins/sdkman-for-fish.nix  | 24 -----
 pkgs/shells/fish/plugins/spark.nix            | 26 -----
 pkgs/shells/fish/plugins/sponge.nix           | 24 -----
 pkgs/shells/fish/plugins/tide.nix             | 31 ------
 pkgs/shells/fish/plugins/transient-fish.nix   | 23 -----
 pkgs/shells/fish/plugins/wakatime-fish.nix    | 31 ------
 pkgs/shells/fish/plugins/z.nix                | 23 -----
 pkgs/top-level/all-packages.nix               |  2 -
 88 files changed, 1209 insertions(+), 1305 deletions(-)
 create mode 100644 pkgs/by-name/fi/fishPlugins/.packageset
 create mode 100644 pkgs/by-name/fi/fishPlugins/_z/z/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/aliases.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/as/async-prompt/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/au/autopair/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/aw/aws/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/ba/bang-bang/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/ba/bass/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/bo/bobthefish/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/bo/bobthefisher/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/bu/buildFishPlugin/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/cl/clownfish/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/co/colored-man-pages/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/do/done/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/ex/exercism-cli-fish-wrapper/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/fi/fifc/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/fi/fish-bd/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/fi/fish-you-should-use/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/fi/fishbang/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/fi/fishtape/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/fi/fishtape_3/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/fo/foreign-env/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/fo/forgit/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/fz/fzf-fish/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/fz/fzf/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/gi/git-abbr/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/gi/github-copilot-cli-fish/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/gr/grc/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/gr/gruvbox/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/hu/humantime-fish/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/hy/hydro/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/ma/macos/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/nv/nvm/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/pi/pisces/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/pl/plugin-git/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/pl/plugin-sudope/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/pu/puffer/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/pu/pure/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/sd/sdkman-for-fish/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/sp/spark/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/sp/sponge/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/ti/tide/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/tr/transient-fish/package.nix
 create mode 100644 pkgs/by-name/fi/fishPlugins/wa/wakatime-fish/package.nix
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

diff --git a/pkgs/by-name/fi/fishPlugins/.packageset b/pkgs/by-name/fi/fishPlugins/.packageset
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/by-name/fi/fishPlugins/_z/z/package.nix b/pkgs/by-name/fi/fishPlugins/_z/z/package.nix
new file mode 100644
index 000000000000..e613a746cc14
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/_z/z/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin rec {
+  pname = "z";
+  version = "0-unstable-2022-04-08";
+
+  src = fetchFromGitHub {
+    owner = "jethrokuan";
+    repo = pname;
+    rev = "85f863f20f24faf675827fb00f3a4e15c7838d76";
+    sha256 = "sha256-+FUBM7CodtZrYKqU542fQD+ZDGrd2438trKM0tIESs0=";
+  };
+
+  meta = {
+    description = "Pure-fish z directory jumping";
+    homepage = "https://github.com/jethrokuan/z";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/aliases.nix b/pkgs/by-name/fi/fishPlugins/aliases.nix
new file mode 100644
index 000000000000..2ccedb2d5133
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/aliases.nix
@@ -0,0 +1,5 @@
+self: super:
+with self;
+lib.mkIf config.allowAliases {
+  autopair-fish = self.autopair; # Added 2023-03-10
+}
diff --git a/pkgs/by-name/fi/fishPlugins/as/async-prompt/package.nix b/pkgs/by-name/fi/fishPlugins/as/async-prompt/package.nix
new file mode 100644
index 000000000000..61285a90c84c
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/as/async-prompt/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin rec {
+  pname = "async-prompt";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "acomagu";
+    repo = "fish-async-prompt";
+    rev = "v${version}";
+    hash = "sha256-B7Ze0a5Zp+5JVsQUOv97mKHh5wiv3ejsDhJMrK7YOx4=";
+  };
+
+  meta = {
+    description = "Make your prompt asynchronous to improve the reactivity";
+    homepage = "https://github.com/acomagu/fish-async-prompt";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/au/autopair/package.nix b/pkgs/by-name/fi/fishPlugins/au/autopair/package.nix
new file mode 100644
index 000000000000..a68f54d284be
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/au/autopair/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin rec {
+  pname = "autopair";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "autopair.fish";
+    rev = version;
+    sha256 = "sha256-s1o188TlwpUQEN3X5MxUlD/2CFCpEkWu83U9O+wg3VU=";
+  };
+
+  meta = {
+    description = "Auto-complete matching pairs in the Fish command line";
+    homepage = "https://github.com/jorgebucaran/autopair.fish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kidonng
+    ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/aw/aws/package.nix b/pkgs/by-name/fi/fishPlugins/aw/aws/package.nix
new file mode 100644
index 000000000000..e67791474c16
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/aw/aws/package.nix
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
diff --git a/pkgs/by-name/fi/fishPlugins/ba/bang-bang/package.nix b/pkgs/by-name/fi/fishPlugins/ba/bang-bang/package.nix
new file mode 100644
index 000000000000..942316d0cbc4
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/ba/bang-bang/package.nix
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
diff --git a/pkgs/by-name/fi/fishPlugins/ba/bass/package.nix b/pkgs/by-name/fi/fishPlugins/ba/bass/package.nix
new file mode 100644
index 000000000000..4894e95c2b47
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/ba/bass/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  python3,
+}:
+
+buildFishPlugin rec {
+  pname = "bass";
+  version = "1.0-unstable-2021-02-18";
+
+  src = fetchFromGitHub {
+    owner = "edc";
+    repo = pname;
+    rev = "2fd3d2157d5271ca3575b13daec975ca4c10577a";
+    sha256 = "0mb01y1d0g8ilsr5m8a71j6xmqlyhf8w4xjf00wkk8k41cz3ypky";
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
diff --git a/pkgs/by-name/fi/fishPlugins/bo/bobthefish/package.nix b/pkgs/by-name/fi/fishPlugins/bo/bobthefish/package.nix
new file mode 100644
index 000000000000..ce433dd92618
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/bo/bobthefish/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "bobthefish";
+  version = "0-unstable-2024-09-24";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "theme-bobthefish";
+    rev = "e3b4d4eafc23516e35f162686f08a42edf844e40";
+    sha256 = "sha256-cXOYvdn74H4rkMWSC7G6bT4wa9d3/3vRnKed2ixRnuA=";
+  };
+
+  meta = {
+    description = "Powerline-style, Git-aware fish theme optimized for awesome";
+    homepage = "https://github.com/oh-my-fish/theme-bobthefish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/bo/bobthefisher/package.nix b/pkgs/by-name/fi/fishPlugins/bo/bobthefisher/package.nix
new file mode 100644
index 000000000000..4242840c8252
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/bo/bobthefisher/package.nix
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
+    sha256 = "sha256-l1DHSZa40BX2/4GCjm5E53UOeFEnMioWbZtCW14WX6k=";
+  };
+
+  meta = {
+    description = "Powerline-style, Git-aware fish theme optimized for awesome (fork of bobthefish)";
+    homepage = "https://github.com/Scrumplex/bobthefisher";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/bu/buildFishPlugin/package.nix b/pkgs/by-name/fi/fishPlugins/bu/buildFishPlugin/package.nix
new file mode 100644
index 000000000000..ce8b99cca1af
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/bu/buildFishPlugin/package.nix
@@ -0,0 +1,86 @@
+{
+  stdenv,
+  lib,
+  writeScript,
+  wrapFish,
+}:
+
+attrs@{
+  pname,
+  version,
+  src,
+
+  name ? "fishplugin-${pname}-${version}",
+  unpackPhase ? "",
+  configurePhase ? ":",
+  buildPhase ? ":",
+  preInstall ? "",
+  postInstall ? "",
+
+  nativeCheckInputs ? [ ],
+  # plugin packages to add to the vendor paths of the test fish shell
+  checkPlugins ? [ ],
+  # vendor directories to add to the function path of the test fish shell
+  checkFunctionDirs ? [ ],
+  # test script to be executed in a fish shell
+  checkPhase ? "",
+  doCheck ? checkPhase != "",
+
+  ...
+}:
+
+let
+  # Do not pass attributes that are only relevant to buildFishPlugin to mkDerivation.
+  drvAttrs = removeAttrs attrs [
+    "checkPlugins"
+    "checkFunctionDirs"
+  ];
+in
+
+stdenv.mkDerivation (
+  drvAttrs
+  // {
+    inherit name;
+    inherit unpackPhase configurePhase buildPhase;
+
+    inherit preInstall postInstall;
+    installPhase = ''
+      runHook preInstall
+
+      (
+        install_vendor_files() {
+          source="$1"
+          target="$out/share/fish/vendor_$2.d"
+
+          # Check if any .fish file exists in $source
+          [ -n "$(shopt -s nullglob; echo $source/*.fish)" ] || return 0
+
+          mkdir -p $target
+          cp $source/*.fish "$target/"
+        }
+
+        install_vendor_files completions completions
+        install_vendor_files functions functions
+        install_vendor_files conf conf
+        install_vendor_files conf.d conf
+      )
+
+      runHook postInstall
+    '';
+
+    inherit doCheck;
+
+    nativeCheckInputs = [
+      (wrapFish {
+        pluginPkgs = checkPlugins;
+        functionDirs = checkFunctionDirs;
+      })
+    ]
+    ++ nativeCheckInputs;
+
+    checkPhase = ''
+      export HOME=$(mktemp -d)  # fish wants a writable home
+      fish "${writeScript "${name}-test" checkPhase}"
+    '';
+  }
+)
diff --git a/pkgs/by-name/fi/fishPlugins/cl/clownfish/package.nix b/pkgs/by-name/fi/fishPlugins/cl/clownfish/package.nix
new file mode 100644
index 000000000000..660eff3632ef
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/cl/clownfish/package.nix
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
+    sha256 = "04xvikyrdm6yxh588vbpwvm04fas76pa7sigsaqrip7yh021xxab";
+  };
+
+  meta = {
+    description = "Fish function to mock the behaviour of commands";
+    homepage = "https://github.com/IlanCosman/clownfish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ euxane ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/co/colored-man-pages/package.nix b/pkgs/by-name/fi/fishPlugins/co/colored-man-pages/package.nix
new file mode 100644
index 000000000000..8069143e8c5c
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/co/colored-man-pages/package.nix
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
+    sha256 = "0ifqdbaw09hd1ai0ykhxl8735fcsm0x2fwfzsk7my2z52ds60bwa";
+  };
+
+  meta = {
+    description = "Fish shell plugin to colorize man pages";
+    homepage = "https://github.com/PatrickF1/colored_man_pages.fish";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jocelynthode ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/do/done/package.nix b/pkgs/by-name/fi/fishPlugins/do/done/package.nix
new file mode 100644
index 000000000000..5f0fd672adf6
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/do/done/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  fishtape,
+}:
+
+buildFishPlugin rec {
+  pname = "done";
+  version = "1.21.1";
+
+  src = fetchFromGitHub {
+    owner = "franciscolourenco";
+    repo = "done";
+    rev = version;
+    hash = "sha256-GZ1ZpcaEfbcex6XvxOFJDJqoD9C5out0W4bkkn768r0=";
+  };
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
+    maintainers = [ lib.maintainers.malo ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/ex/exercism-cli-fish-wrapper/package.nix b/pkgs/by-name/fi/fishPlugins/ex/exercism-cli-fish-wrapper/package.nix
new file mode 100644
index 000000000000..1c1c68379677
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/ex/exercism-cli-fish-wrapper/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+buildFishPlugin {
+  pname = "exercism-cli-fish-wrapper";
+  version = "0-unstable-2025-09-28";
+
+  src = fetchFromGitHub {
+    owner = "glennj";
+    repo = "exercism-cli-fish-wrapper";
+    rev = "f6627c00324b2599239e3835af39adce04e1091c";
+    hash = "sha256-bS1NN6oWi5j9uPwhuMApDRZlVYwOwlIC9NcdBZ9noL8=";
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
diff --git a/pkgs/by-name/fi/fishPlugins/fi/fifc/package.nix b/pkgs/by-name/fi/fishPlugins/fi/fifc/package.nix
new file mode 100644
index 000000000000..a3b4ae23068b
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/fi/fifc/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin rec {
+  pname = "fifc";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "gazorby";
+    repo = "fifc";
+    rev = "v${version}";
+    hash = "sha256-p5E4Mx6j8hcM1bDbeftikyhfHxQ+qPDanuM1wNqGm6E=";
+  };
+
+  meta = {
+    description = "Fzf powers on top of fish completion engine and allows customizable completion rules";
+    homepage = "https://github.com/gazorby/fifc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hmajid2301 ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/fi/fish-bd/package.nix b/pkgs/by-name/fi/fishPlugins/fi/fish-bd/package.nix
new file mode 100644
index 000000000000..154fc6213389
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/fi/fish-bd/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+buildFishPlugin rec {
+  pname = "fish-bd";
+  version = "1.3.3";
+
+  src = fetchFromGitHub {
+    owner = "0rax";
+    repo = "fish-bd";
+    rev = "v${version}";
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
+}
diff --git a/pkgs/by-name/fi/fishPlugins/fi/fish-you-should-use/package.nix b/pkgs/by-name/fi/fishPlugins/fi/fish-you-should-use/package.nix
new file mode 100644
index 000000000000..96c2e07447f3
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/fi/fish-you-should-use/package.nix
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
diff --git a/pkgs/by-name/fi/fishPlugins/fi/fishbang/package.nix b/pkgs/by-name/fi/fishPlugins/fi/fishbang/package.nix
new file mode 100644
index 000000000000..0efced780dca
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/fi/fishbang/package.nix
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
diff --git a/pkgs/by-name/fi/fishPlugins/fi/fishtape/package.nix b/pkgs/by-name/fi/fishPlugins/fi/fishtape/package.nix
new file mode 100644
index 000000000000..6bfe0dba1a7d
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/fi/fishtape/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin rec {
+  pname = "fishtape";
+  version = "2.1.3";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "fishtape";
+    rev = version;
+    sha256 = "0dxcyhs2shhgy5xnwcimqja8vqsyk841x486lgq13i3y1h0kp2kd";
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
+}
diff --git a/pkgs/by-name/fi/fishPlugins/fi/fishtape_3/package.nix b/pkgs/by-name/fi/fishPlugins/fi/fishtape_3/package.nix
new file mode 100644
index 000000000000..dcec083218a3
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/fi/fishtape_3/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin rec {
+  pname = "fishtape";
+  version = "3.0.1";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "fishtape";
+    rev = version;
+    sha256 = "072a3qbk1lpxw53bxp91drsffylx8fbywhss3x0jbnayn9m8i7aa";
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
+}
diff --git a/pkgs/by-name/fi/fishPlugins/fo/foreign-env/package.nix b/pkgs/by-name/fi/fishPlugins/fo/foreign-env/package.nix
new file mode 100644
index 000000000000..287009acce4d
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/fo/foreign-env/package.nix
@@ -0,0 +1,32 @@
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
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jgillich
+      prince213
+    ];
+    platforms = with lib.platforms; unix;
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/fo/forgit/package.nix b/pkgs/by-name/fi/fishPlugins/fo/forgit/package.nix
new file mode 100644
index 000000000000..25212f3f17b2
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/fo/forgit/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin rec {
+  pname = "forgit";
+  version = "26.01.0";
+
+  src = fetchFromGitHub {
+    owner = "wfxr";
+    repo = "forgit";
+    rev = version;
+    hash = "sha256-3PjKFARsN3BE5c3/JonNj+LpKBPT1N3hc1bK6NdWDTQ=";
+  };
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
+}
diff --git a/pkgs/by-name/fi/fishPlugins/fz/fzf-fish/package.nix b/pkgs/by-name/fi/fishPlugins/fz/fzf-fish/package.nix
new file mode 100644
index 000000000000..d4104c22a69e
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/fz/fzf-fish/package.nix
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
+buildFishPlugin rec {
+  pname = "fzf.fish";
+  version = "10.3";
+
+  src = fetchFromGitHub {
+    owner = "PatrickF1";
+    repo = "fzf.fish";
+    rev = "v${version}";
+    hash = "sha256-T8KYLA/r/gOKvAivKRoeqIwE2pINlxFQtZJHpOy9GMM=";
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
+    changelog = "https://github.com/PatrickF1/fzf.fish/releases/tag/${src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      euxane
+      natsukium
+    ];
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/fz/fzf/package.nix b/pkgs/by-name/fi/fishPlugins/fz/fzf/package.nix
new file mode 100644
index 000000000000..fccbc588c715
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/fz/fzf/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin rec {
+  pname = "fzf";
+  version = "0.16.6-unstable-2021-05-12";
+
+  src = fetchFromGitHub {
+    owner = "jethrokuan";
+    repo = pname;
+    rev = "479fa67d7439b23095e01b64987ae79a91a4e283";
+    sha256 = "sha256-28QW/WTLckR4lEfHv6dSotwkAKpNJFCShxmKFGQQ1Ew=";
+  };
+
+  meta = {
+    description = "Ef-fish-ient fish keybindings for fzf";
+    homepage = "https://github.com/jethrokuan/fzf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/gi/git-abbr/package.nix b/pkgs/by-name/fi/fishPlugins/gi/git-abbr/package.nix
new file mode 100644
index 000000000000..c9a0d588c0e4
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/gi/git-abbr/package.nix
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
diff --git a/pkgs/by-name/fi/fishPlugins/gi/github-copilot-cli-fish/package.nix b/pkgs/by-name/fi/fishPlugins/gi/github-copilot-cli-fish/package.nix
new file mode 100644
index 000000000000..0a6b078aad78
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/gi/github-copilot-cli-fish/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin rec {
+  pname = "github-copilot-cli.fish";
+  version = "0.1.33.1";
+
+  src = fetchFromGitHub {
+    owner = "z11i";
+    repo = pname;
+    rev = version;
+    hash = "sha256-CFXbeO0euC/UtvQV0KCz4WQfdJgsuXKPM6M9oaw7hvg=";
+  };
+
+  meta = {
+    description = "GitHub Copilot CLI aliases for Fish Shell";
+    homepage = "https://github.com/z11i/github-copilot-cli.fish";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.malo ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/gr/grc/package.nix b/pkgs/by-name/fi/fishPlugins/gr/grc/package.nix
new file mode 100644
index 000000000000..15a8b09135be
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/gr/grc/package.nix
@@ -0,0 +1,28 @@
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
+    sha256 = "sha256-NQa12L0zlEz2EJjMDhWUhw5cz/zcFokjuCK5ZofTn+Q=";
+  };
+
+  postInstall = ''
+    cp conf.d/executables $out/share/fish/vendor_conf.d/
+  '';
+
+  meta = {
+    description = "Grc Colourizer for some commands on Fish shell";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ onny ];
+    platforms = with lib.platforms; unix;
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/gr/gruvbox/package.nix b/pkgs/by-name/fi/fishPlugins/gr/gruvbox/package.nix
new file mode 100644
index 000000000000..c4822659f699
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/gr/gruvbox/package.nix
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
diff --git a/pkgs/by-name/fi/fishPlugins/hu/humantime-fish/package.nix b/pkgs/by-name/fi/fishPlugins/hu/humantime-fish/package.nix
new file mode 100644
index 000000000000..89be08861cdf
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/hu/humantime-fish/package.nix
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
+    sha256 = "sha256-792rPsf2WDIYcP8gn6TbHh9RZvskfOAL/oKfpilaLh0=";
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
diff --git a/pkgs/by-name/fi/fishPlugins/hy/hydro/package.nix b/pkgs/by-name/fi/fishPlugins/hy/hydro/package.nix
new file mode 100644
index 000000000000..dc33038c5545
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/hy/hydro/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin {
+  pname = "hydro";
+  version = "0-unstable-2024-11-02";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "hydro";
+    rev = "9c93b89573bd722f766f2190a862ae55e728f6ba";
+    hash = "sha256-QYq4sU41/iKvDUczWLYRGqDQpVASF/+6brJJ8IxypjE=";
+  };
+
+  meta = {
+    description = "Ultra-pure, lag-free prompt with async Git status";
+    homepage = "https://github.com/jorgebucaran/hydro";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/ma/macos/package.nix b/pkgs/by-name/fi/fishPlugins/ma/macos/package.nix
new file mode 100644
index 000000000000..ee9c2f2e4c8b
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/ma/macos/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildFishPlugin rec {
+  pname = "macos";
+  version = "7.2.0";
+
+  src = fetchFromGitHub {
+    owner = "halostatue";
+    repo = "fish-macos";
+    tag = "v${version}";
+    hash = "sha256-yTwN2ztdU+vk+AXEfsJUN7J4KqrbLSWHgA0q5rUT5CE=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "MacOS functions for Fish";
+    homepage = "https://github.com/halostatue/fish-macos";
+    changelog = "https://github.com/halostatue/fish-macos/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.samasaur ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/nv/nvm/package.nix b/pkgs/by-name/fi/fishPlugins/nv/nvm/package.nix
new file mode 100644
index 000000000000..03a0f9137b98
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/nv/nvm/package.nix
@@ -0,0 +1,24 @@
+{
+  buildFishPlugin,
+  fetchFromGitHub,
+  lib,
+}:
+buildFishPlugin rec {
+  pname = "nvm";
+  version = "2.2.17";
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "nvm.fish";
+    tag = version;
+    hash = "sha256-BNnoP9gLQuZQt/0SOOsZaYOexNN2K7PKWT/paS0BJJY=";
+  };
+
+  meta = {
+    description = "Node.js version manager you'll adore, crafted just for Fish";
+    homepage = "https://github.com/jorgebucaran/nvm.fish";
+    changelog = "https://github.com/jorgebucaran/nvm.fish/releases/tag/${version}/CHANGELOG.md";
+    downloadPage = "https://github.com/jorgebucaran/nvm.fish/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pta2002 ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/pi/pisces/package.nix b/pkgs/by-name/fi/fishPlugins/pi/pisces/package.nix
new file mode 100644
index 000000000000..0ddbe19c83b3
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/pi/pisces/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin rec {
+  pname = "pisces";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "laughedelic";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-Oou2IeNNAqR00ZT3bss/DbhrJjGeMsn9dBBYhgdafBw=";
+  };
+
+  meta = {
+    description = "Paired symbols in the command line";
+    homepage = "https://github.com/laughedelic/pisces";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ vanilla ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/pl/plugin-git/package.nix b/pkgs/by-name/fi/fishPlugins/pl/plugin-git/package.nix
new file mode 100644
index 000000000000..ea5c8edbffd7
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/pl/plugin-git/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin rec {
+  pname = "plugin-git";
+  version = "0.3";
+
+  src = fetchFromGitHub {
+    owner = "jhillyerd";
+    repo = "plugin-git";
+    tag = "v${version}";
+    hash = "sha256-p7vvwisu3mvVOE1DcALbzuGJqWBcE1h71UjaopGdxE0=";
+  };
+
+  meta = {
+    description = "Git plugin for fish (similar to oh-my-zsh git)";
+    homepage = "https://github.com/jhillyerd/plugin-git";
+    changelog = "https://github.com/jhillyerd/plugin-git/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      unsolvedcypher
+    ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/pl/plugin-sudope/package.nix b/pkgs/by-name/fi/fishPlugins/pl/plugin-sudope/package.nix
new file mode 100644
index 000000000000..58907dc9c2af
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/pl/plugin-sudope/package.nix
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
diff --git a/pkgs/by-name/fi/fishPlugins/pu/puffer/package.nix b/pkgs/by-name/fi/fishPlugins/pu/puffer/package.nix
new file mode 100644
index 000000000000..107191ca52e6
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/pu/puffer/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin rec {
+  pname = "puffer";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "nickeb96";
+    repo = "puffer-fish";
+    rev = "v${version}";
+    hash = "sha256-2niYj0NLfmVIQguuGTA7RrPIcorJEPkxhH6Dhcy+6Bk=";
+  };
+
+  meta = {
+    description = "Text Expansions for Fish";
+    homepage = "https://github.com/nickeb96/puffer-fish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ quantenzitrone ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/pu/pure/package.nix b/pkgs/by-name/fi/fishPlugins/pu/pure/package.nix
new file mode 100644
index 000000000000..e4ce0bba041c
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/pu/pure/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  git,
+  fishtape_3,
+}:
+
+buildFishPlugin rec {
+  pname = "pure";
+  version = "4.12.0";
+
+  src = fetchFromGitHub {
+    owner = "pure-fish";
+    repo = "pure";
+    rev = "v${version}";
+    hash = "sha256-QG/saZReqpYiSXTG+nPmkJ5ETAAdo0mVrUqyepu7Pvs=";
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
+  meta = {
+    description = "Pretty, minimal and fast Fish prompt, ported from zsh";
+    homepage = "https://github.com/pure-fish/pure";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ euxane ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/sd/sdkman-for-fish/package.nix b/pkgs/by-name/fi/fishPlugins/sd/sdkman-for-fish/package.nix
new file mode 100644
index 000000000000..826215e0ed03
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/sd/sdkman-for-fish/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin rec {
+  pname = "sdkman-for-fish";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "reitzig";
+    repo = "sdkman-for-fish";
+    rev = "v${version}";
+    hash = "sha256-7cgyR3hQ30Jv+9lJS5qaBvSaI/0YVT8xPXlUhDBTdFc=";
+  };
+
+  meta = {
+    description = "Adds support for SDKMAN! to fish";
+    homepage = "https://github.com/reitzig/sdkman-for-fish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ giorgiga ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/sp/spark/package.nix b/pkgs/by-name/fi/fishPlugins/sp/spark/package.nix
new file mode 100644
index 000000000000..818536596f3f
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/sp/spark/package.nix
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
diff --git a/pkgs/by-name/fi/fishPlugins/sp/sponge/package.nix b/pkgs/by-name/fi/fishPlugins/sp/sponge/package.nix
new file mode 100644
index 000000000000..ad6a9b088b58
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/sp/sponge/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin rec {
+  pname = "sponge";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "meaningful-ooo";
+    repo = "sponge";
+    rev = version;
+    sha256 = "sha256-MdcZUDRtNJdiyo2l9o5ma7nAX84xEJbGFhAVhK+Zm1w=";
+  };
+
+  meta = {
+    description = "Keeps your fish shell history clean from typos, incorrectly used commands and everything you don't want to store due to privacy reasons";
+    homepage = "https://github.com/meaningful-ooo/sponge";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ quantenzitrone ];
+  };
+}
diff --git a/pkgs/by-name/fi/fishPlugins/ti/tide/package.nix b/pkgs/by-name/fi/fishPlugins/ti/tide/package.nix
new file mode 100644
index 000000000000..e53f0cdaf3de
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/ti/tide/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+# Due to a quirk in tide breaking wrapFish, we need to add additional commands in the config.fish
+# Refer to the following comment to get you setup: https://github.com/NixOS/nixpkgs/pull/201646#issuecomment-1320893716
+buildFishPlugin rec {
+  pname = "tide";
+  version = "6.2.0";
+
+  src = fetchFromGitHub {
+    owner = "IlanCosman";
+    repo = "tide";
+    rev = "v${version}";
+    hash = "sha256-1ApDjBUZ1o5UyfQijv9a3uQJ/ZuQFfpNmHiDWzoHyuw=";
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
+}
diff --git a/pkgs/by-name/fi/fishPlugins/tr/transient-fish/package.nix b/pkgs/by-name/fi/fishPlugins/tr/transient-fish/package.nix
new file mode 100644
index 000000000000..e075197c2a7f
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/tr/transient-fish/package.nix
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
diff --git a/pkgs/by-name/fi/fishPlugins/wa/wakatime-fish/package.nix b/pkgs/by-name/fi/fishPlugins/wa/wakatime-fish/package.nix
new file mode 100644
index 000000000000..53e5a0683b46
--- /dev/null
+++ b/pkgs/by-name/fi/fishPlugins/wa/wakatime-fish/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  wakatime-cli,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin rec {
+  pname = "wakatime-fish";
+  version = "0.0.6";
+
+  src = fetchFromGitHub {
+    owner = "ik11235";
+    repo = "wakatime.fish";
+    rev = "v${version}";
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
+}
diff --git a/pkgs/shells/fish/plugins/async-prompt.nix b/pkgs/shells/fish/plugins/async-prompt.nix
deleted file mode 100644
index 61285a90c84c..000000000000
--- a/pkgs/shells/fish/plugins/async-prompt.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin rec {
-  pname = "async-prompt";
-  version = "1.2.0";
-
-  src = fetchFromGitHub {
-    owner = "acomagu";
-    repo = "fish-async-prompt";
-    rev = "v${version}";
-    hash = "sha256-B7Ze0a5Zp+5JVsQUOv97mKHh5wiv3ejsDhJMrK7YOx4=";
-  };
-
-  meta = {
-    description = "Make your prompt asynchronous to improve the reactivity";
-    homepage = "https://github.com/acomagu/fish-async-prompt";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/autopair.nix b/pkgs/shells/fish/plugins/autopair.nix
deleted file mode 100644
index a68f54d284be..000000000000
--- a/pkgs/shells/fish/plugins/autopair.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin rec {
-  pname = "autopair";
-  version = "1.0.4";
-
-  src = fetchFromGitHub {
-    owner = "jorgebucaran";
-    repo = "autopair.fish";
-    rev = version;
-    sha256 = "sha256-s1o188TlwpUQEN3X5MxUlD/2CFCpEkWu83U9O+wg3VU=";
-  };
-
-  meta = {
-    description = "Auto-complete matching pairs in the Fish command line";
-    homepage = "https://github.com/jorgebucaran/autopair.fish";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      kidonng
-    ];
-  };
-}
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
index 4894e95c2b47..000000000000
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
-buildFishPlugin rec {
-  pname = "bass";
-  version = "1.0-unstable-2021-02-18";
-
-  src = fetchFromGitHub {
-    owner = "edc";
-    repo = pname;
-    rev = "2fd3d2157d5271ca3575b13daec975ca4c10577a";
-    sha256 = "0mb01y1d0g8ilsr5m8a71j6xmqlyhf8w4xjf00wkk8k41cz3ypky";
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
index ce433dd92618..000000000000
--- a/pkgs/shells/fish/plugins/bobthefish.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin {
-  pname = "bobthefish";
-  version = "0-unstable-2024-09-24";
-
-  src = fetchFromGitHub {
-    owner = "oh-my-fish";
-    repo = "theme-bobthefish";
-    rev = "e3b4d4eafc23516e35f162686f08a42edf844e40";
-    sha256 = "sha256-cXOYvdn74H4rkMWSC7G6bT4wa9d3/3vRnKed2ixRnuA=";
-  };
-
-  meta = {
-    description = "Powerline-style, Git-aware fish theme optimized for awesome";
-    homepage = "https://github.com/oh-my-fish/theme-bobthefish";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Scrumplex ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/bobthefisher.nix b/pkgs/shells/fish/plugins/bobthefisher.nix
deleted file mode 100644
index 4242840c8252..000000000000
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
-    sha256 = "sha256-l1DHSZa40BX2/4GCjm5E53UOeFEnMioWbZtCW14WX6k=";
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
index ce8b99cca1af..000000000000
--- a/pkgs/shells/fish/plugins/build-fish-plugin.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  stdenv,
-  lib,
-  writeScript,
-  wrapFish,
-}:
-
-attrs@{
-  pname,
-  version,
-  src,
-
-  name ? "fishplugin-${pname}-${version}",
-  unpackPhase ? "",
-  configurePhase ? ":",
-  buildPhase ? ":",
-  preInstall ? "",
-  postInstall ? "",
-
-  nativeCheckInputs ? [ ],
-  # plugin packages to add to the vendor paths of the test fish shell
-  checkPlugins ? [ ],
-  # vendor directories to add to the function path of the test fish shell
-  checkFunctionDirs ? [ ],
-  # test script to be executed in a fish shell
-  checkPhase ? "",
-  doCheck ? checkPhase != "",
-
-  ...
-}:
-
-let
-  # Do not pass attributes that are only relevant to buildFishPlugin to mkDerivation.
-  drvAttrs = removeAttrs attrs [
-    "checkPlugins"
-    "checkFunctionDirs"
-  ];
-in
-
-stdenv.mkDerivation (
-  drvAttrs
-  // {
-    inherit name;
-    inherit unpackPhase configurePhase buildPhase;
-
-    inherit preInstall postInstall;
-    installPhase = ''
-      runHook preInstall
-
-      (
-        install_vendor_files() {
-          source="$1"
-          target="$out/share/fish/vendor_$2.d"
-
-          # Check if any .fish file exists in $source
-          [ -n "$(shopt -s nullglob; echo $source/*.fish)" ] || return 0
-
-          mkdir -p $target
-          cp $source/*.fish "$target/"
-        }
-
-        install_vendor_files completions completions
-        install_vendor_files functions functions
-        install_vendor_files conf conf
-        install_vendor_files conf.d conf
-      )
-
-      runHook postInstall
-    '';
-
-    inherit doCheck;
-
-    nativeCheckInputs = [
-      (wrapFish {
-        pluginPkgs = checkPlugins;
-        functionDirs = checkFunctionDirs;
-      })
-    ]
-    ++ nativeCheckInputs;
-
-    checkPhase = ''
-      export HOME=$(mktemp -d)  # fish wants a writable home
-      fish "${writeScript "${name}-test" checkPhase}"
-    '';
-  }
-)
diff --git a/pkgs/shells/fish/plugins/clownfish.nix b/pkgs/shells/fish/plugins/clownfish.nix
deleted file mode 100644
index 660eff3632ef..000000000000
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
-    sha256 = "04xvikyrdm6yxh588vbpwvm04fas76pa7sigsaqrip7yh021xxab";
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
index 8069143e8c5c..000000000000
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
-    sha256 = "0ifqdbaw09hd1ai0ykhxl8735fcsm0x2fwfzsk7my2z52ds60bwa";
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
index 0620be997416..000000000000
--- a/pkgs/shells/fish/plugins/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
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
index 5f0fd672adf6..000000000000
--- a/pkgs/shells/fish/plugins/done.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  fishtape,
-}:
-
-buildFishPlugin rec {
-  pname = "done";
-  version = "1.21.1";
-
-  src = fetchFromGitHub {
-    owner = "franciscolourenco";
-    repo = "done";
-    rev = version;
-    hash = "sha256-GZ1ZpcaEfbcex6XvxOFJDJqoD9C5out0W4bkkn768r0=";
-  };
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
-    maintainers = [ lib.maintainers.malo ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix b/pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix
deleted file mode 100644
index 1c1c68379677..000000000000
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
-  version = "0-unstable-2025-09-28";
-
-  src = fetchFromGitHub {
-    owner = "glennj";
-    repo = "exercism-cli-fish-wrapper";
-    rev = "f6627c00324b2599239e3835af39adce04e1091c";
-    hash = "sha256-bS1NN6oWi5j9uPwhuMApDRZlVYwOwlIC9NcdBZ9noL8=";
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
index a3b4ae23068b..000000000000
--- a/pkgs/shells/fish/plugins/fifc.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin rec {
-  pname = "fifc";
-  version = "0.1.1";
-
-  src = fetchFromGitHub {
-    owner = "gazorby";
-    repo = "fifc";
-    rev = "v${version}";
-    hash = "sha256-p5E4Mx6j8hcM1bDbeftikyhfHxQ+qPDanuM1wNqGm6E=";
-  };
-
-  meta = {
-    description = "Fzf powers on top of fish completion engine and allows customizable completion rules";
-    homepage = "https://github.com/gazorby/fifc";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hmajid2301 ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/fish-bd.nix b/pkgs/shells/fish/plugins/fish-bd.nix
deleted file mode 100644
index 154fc6213389..000000000000
--- a/pkgs/shells/fish/plugins/fish-bd.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  gitUpdater,
-}:
-buildFishPlugin rec {
-  pname = "fish-bd";
-  version = "1.3.3";
-
-  src = fetchFromGitHub {
-    owner = "0rax";
-    repo = "fish-bd";
-    rev = "v${version}";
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
-}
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
index 6bfe0dba1a7d..000000000000
--- a/pkgs/shells/fish/plugins/fishtape.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin rec {
-  pname = "fishtape";
-  version = "2.1.3";
-
-  src = fetchFromGitHub {
-    owner = "jorgebucaran";
-    repo = "fishtape";
-    rev = version;
-    sha256 = "0dxcyhs2shhgy5xnwcimqja8vqsyk841x486lgq13i3y1h0kp2kd";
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
-}
diff --git a/pkgs/shells/fish/plugins/fishtape_3.nix b/pkgs/shells/fish/plugins/fishtape_3.nix
deleted file mode 100644
index dcec083218a3..000000000000
--- a/pkgs/shells/fish/plugins/fishtape_3.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin rec {
-  pname = "fishtape";
-  version = "3.0.1";
-
-  src = fetchFromGitHub {
-    owner = "jorgebucaran";
-    repo = "fishtape";
-    rev = version;
-    sha256 = "072a3qbk1lpxw53bxp91drsffylx8fbywhss3x0jbnayn9m8i7aa";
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
-}
diff --git a/pkgs/shells/fish/plugins/foreign-env/default.nix b/pkgs/shells/fish/plugins/foreign-env/default.nix
deleted file mode 100644
index 287009acce4d..000000000000
--- a/pkgs/shells/fish/plugins/foreign-env/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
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
index 25212f3f17b2..000000000000
--- a/pkgs/shells/fish/plugins/forgit.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin rec {
-  pname = "forgit";
-  version = "26.01.0";
-
-  src = fetchFromGitHub {
-    owner = "wfxr";
-    repo = "forgit";
-    rev = version;
-    hash = "sha256-3PjKFARsN3BE5c3/JonNj+LpKBPT1N3hc1bK6NdWDTQ=";
-  };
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
-}
diff --git a/pkgs/shells/fish/plugins/fzf-fish.nix b/pkgs/shells/fish/plugins/fzf-fish.nix
deleted file mode 100644
index d4104c22a69e..000000000000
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
-buildFishPlugin rec {
-  pname = "fzf.fish";
-  version = "10.3";
-
-  src = fetchFromGitHub {
-    owner = "PatrickF1";
-    repo = "fzf.fish";
-    rev = "v${version}";
-    hash = "sha256-T8KYLA/r/gOKvAivKRoeqIwE2pINlxFQtZJHpOy9GMM=";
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
-    changelog = "https://github.com/PatrickF1/fzf.fish/releases/tag/${src.rev}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      euxane
-      natsukium
-    ];
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/shells/fish/plugins/fzf.nix b/pkgs/shells/fish/plugins/fzf.nix
deleted file mode 100644
index fccbc588c715..000000000000
--- a/pkgs/shells/fish/plugins/fzf.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin rec {
-  pname = "fzf";
-  version = "0.16.6-unstable-2021-05-12";
-
-  src = fetchFromGitHub {
-    owner = "jethrokuan";
-    repo = pname;
-    rev = "479fa67d7439b23095e01b64987ae79a91a4e283";
-    sha256 = "sha256-28QW/WTLckR4lEfHv6dSotwkAKpNJFCShxmKFGQQ1Ew=";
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
index 0a6b078aad78..000000000000
--- a/pkgs/shells/fish/plugins/github-copilot-cli-fish.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin rec {
-  pname = "github-copilot-cli.fish";
-  version = "0.1.33.1";
-
-  src = fetchFromGitHub {
-    owner = "z11i";
-    repo = pname;
-    rev = version;
-    hash = "sha256-CFXbeO0euC/UtvQV0KCz4WQfdJgsuXKPM6M9oaw7hvg=";
-  };
-
-  meta = {
-    description = "GitHub Copilot CLI aliases for Fish Shell";
-    homepage = "https://github.com/z11i/github-copilot-cli.fish";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.malo ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/grc.nix b/pkgs/shells/fish/plugins/grc.nix
deleted file mode 100644
index 15a8b09135be..000000000000
--- a/pkgs/shells/fish/plugins/grc.nix
+++ /dev/null
@@ -1,28 +0,0 @@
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
-    sha256 = "sha256-NQa12L0zlEz2EJjMDhWUhw5cz/zcFokjuCK5ZofTn+Q=";
-  };
-
-  postInstall = ''
-    cp conf.d/executables $out/share/fish/vendor_conf.d/
-  '';
-
-  meta = {
-    description = "Grc Colourizer for some commands on Fish shell";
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
index 89be08861cdf..000000000000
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
-    sha256 = "sha256-792rPsf2WDIYcP8gn6TbHh9RZvskfOAL/oKfpilaLh0=";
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
index dc33038c5545..000000000000
--- a/pkgs/shells/fish/plugins/hydro.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin {
-  pname = "hydro";
-  version = "0-unstable-2024-11-02";
-
-  src = fetchFromGitHub {
-    owner = "jorgebucaran";
-    repo = "hydro";
-    rev = "9c93b89573bd722f766f2190a862ae55e728f6ba";
-    hash = "sha256-QYq4sU41/iKvDUczWLYRGqDQpVASF/+6brJJ8IxypjE=";
-  };
-
-  meta = {
-    description = "Ultra-pure, lag-free prompt with async Git status";
-    homepage = "https://github.com/jorgebucaran/hydro";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/macos.nix b/pkgs/shells/fish/plugins/macos.nix
deleted file mode 100644
index ee9c2f2e4c8b..000000000000
--- a/pkgs/shells/fish/plugins/macos.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-buildFishPlugin rec {
-  pname = "macos";
-  version = "7.2.0";
-
-  src = fetchFromGitHub {
-    owner = "halostatue";
-    repo = "fish-macos";
-    tag = "v${version}";
-    hash = "sha256-yTwN2ztdU+vk+AXEfsJUN7J4KqrbLSWHgA0q5rUT5CE=";
-  };
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "MacOS functions for Fish";
-    homepage = "https://github.com/halostatue/fish-macos";
-    changelog = "https://github.com/halostatue/fish-macos/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.samasaur ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/nvm.nix b/pkgs/shells/fish/plugins/nvm.nix
deleted file mode 100644
index 03a0f9137b98..000000000000
--- a/pkgs/shells/fish/plugins/nvm.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  buildFishPlugin,
-  fetchFromGitHub,
-  lib,
-}:
-buildFishPlugin rec {
-  pname = "nvm";
-  version = "2.2.17";
-  src = fetchFromGitHub {
-    owner = "jorgebucaran";
-    repo = "nvm.fish";
-    tag = version;
-    hash = "sha256-BNnoP9gLQuZQt/0SOOsZaYOexNN2K7PKWT/paS0BJJY=";
-  };
-
-  meta = {
-    description = "Node.js version manager you'll adore, crafted just for Fish";
-    homepage = "https://github.com/jorgebucaran/nvm.fish";
-    changelog = "https://github.com/jorgebucaran/nvm.fish/releases/tag/${version}/CHANGELOG.md";
-    downloadPage = "https://github.com/jorgebucaran/nvm.fish/releases";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pta2002 ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/pisces.nix b/pkgs/shells/fish/plugins/pisces.nix
deleted file mode 100644
index 0ddbe19c83b3..000000000000
--- a/pkgs/shells/fish/plugins/pisces.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin rec {
-  pname = "pisces";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "laughedelic";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-Oou2IeNNAqR00ZT3bss/DbhrJjGeMsn9dBBYhgdafBw=";
-  };
-
-  meta = {
-    description = "Paired symbols in the command line";
-    homepage = "https://github.com/laughedelic/pisces";
-    license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ vanilla ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/plugin-git.nix b/pkgs/shells/fish/plugins/plugin-git.nix
deleted file mode 100644
index ea5c8edbffd7..000000000000
--- a/pkgs/shells/fish/plugins/plugin-git.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin rec {
-  pname = "plugin-git";
-  version = "0.3";
-
-  src = fetchFromGitHub {
-    owner = "jhillyerd";
-    repo = "plugin-git";
-    tag = "v${version}";
-    hash = "sha256-p7vvwisu3mvVOE1DcALbzuGJqWBcE1h71UjaopGdxE0=";
-  };
-
-  meta = {
-    description = "Git plugin for fish (similar to oh-my-zsh git)";
-    homepage = "https://github.com/jhillyerd/plugin-git";
-    changelog = "https://github.com/jhillyerd/plugin-git/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      GaetanLepage
-      unsolvedcypher
-    ];
-  };
-}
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
index 107191ca52e6..000000000000
--- a/pkgs/shells/fish/plugins/puffer.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin rec {
-  pname = "puffer";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "nickeb96";
-    repo = "puffer-fish";
-    rev = "v${version}";
-    hash = "sha256-2niYj0NLfmVIQguuGTA7RrPIcorJEPkxhH6Dhcy+6Bk=";
-  };
-
-  meta = {
-    description = "Text Expansions for Fish";
-    homepage = "https://github.com/nickeb96/puffer-fish";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ quantenzitrone ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/pure.nix b/pkgs/shells/fish/plugins/pure.nix
deleted file mode 100644
index e4ce0bba041c..000000000000
--- a/pkgs/shells/fish/plugins/pure.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-  git,
-  fishtape_3,
-}:
-
-buildFishPlugin rec {
-  pname = "pure";
-  version = "4.12.0";
-
-  src = fetchFromGitHub {
-    owner = "pure-fish";
-    repo = "pure";
-    rev = "v${version}";
-    hash = "sha256-QG/saZReqpYiSXTG+nPmkJ5ETAAdo0mVrUqyepu7Pvs=";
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
-  meta = {
-    description = "Pretty, minimal and fast Fish prompt, ported from zsh";
-    homepage = "https://github.com/pure-fish/pure";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ euxane ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/sdkman-for-fish.nix b/pkgs/shells/fish/plugins/sdkman-for-fish.nix
deleted file mode 100644
index 826215e0ed03..000000000000
--- a/pkgs/shells/fish/plugins/sdkman-for-fish.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin rec {
-  pname = "sdkman-for-fish";
-  version = "2.1.0";
-
-  src = fetchFromGitHub {
-    owner = "reitzig";
-    repo = "sdkman-for-fish";
-    rev = "v${version}";
-    hash = "sha256-7cgyR3hQ30Jv+9lJS5qaBvSaI/0YVT8xPXlUhDBTdFc=";
-  };
-
-  meta = {
-    description = "Adds support for SDKMAN! to fish";
-    homepage = "https://github.com/reitzig/sdkman-for-fish";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ giorgiga ];
-  };
-}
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
index ad6a9b088b58..000000000000
--- a/pkgs/shells/fish/plugins/sponge.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin rec {
-  pname = "sponge";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "meaningful-ooo";
-    repo = "sponge";
-    rev = version;
-    sha256 = "sha256-MdcZUDRtNJdiyo2l9o5ma7nAX84xEJbGFhAVhK+Zm1w=";
-  };
-
-  meta = {
-    description = "Keeps your fish shell history clean from typos, incorrectly used commands and everything you don't want to store due to privacy reasons";
-    homepage = "https://github.com/meaningful-ooo/sponge";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ quantenzitrone ];
-  };
-}
diff --git a/pkgs/shells/fish/plugins/tide.nix b/pkgs/shells/fish/plugins/tide.nix
deleted file mode 100644
index e53f0cdaf3de..000000000000
--- a/pkgs/shells/fish/plugins/tide.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-# Due to a quirk in tide breaking wrapFish, we need to add additional commands in the config.fish
-# Refer to the following comment to get you setup: https://github.com/NixOS/nixpkgs/pull/201646#issuecomment-1320893716
-buildFishPlugin rec {
-  pname = "tide";
-  version = "6.2.0";
-
-  src = fetchFromGitHub {
-    owner = "IlanCosman";
-    repo = "tide";
-    rev = "v${version}";
-    hash = "sha256-1ApDjBUZ1o5UyfQijv9a3uQJ/ZuQFfpNmHiDWzoHyuw=";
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
-}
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
index 53e5a0683b46..000000000000
--- a/pkgs/shells/fish/plugins/wakatime-fish.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  wakatime-cli,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-
-buildFishPlugin rec {
-  pname = "wakatime-fish";
-  version = "0.0.6";
-
-  src = fetchFromGitHub {
-    owner = "ik11235";
-    repo = "wakatime.fish";
-    rev = "v${version}";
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
-}
diff --git a/pkgs/shells/fish/plugins/z.nix b/pkgs/shells/fish/plugins/z.nix
deleted file mode 100644
index e613a746cc14..000000000000
--- a/pkgs/shells/fish/plugins/z.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  buildFishPlugin,
-  fetchFromGitHub,
-}:
-buildFishPlugin rec {
-  pname = "z";
-  version = "0-unstable-2022-04-08";
-
-  src = fetchFromGitHub {
-    owner = "jethrokuan";
-    repo = pname;
-    rev = "85f863f20f24faf675827fb00f3a4e15c7838d76";
-    sha256 = "sha256-+FUBM7CodtZrYKqU542fQD+ZDGrd2438trKM0tIESs0=";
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
index 62ad43344497..e74c774020d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4015,8 +4015,6 @@ with pkgs;
 
   wrapFish = callPackage ../shells/fish/wrapper.nix { };
 
-  fishPlugins = recurseIntoAttrs (callPackage ../shells/fish/plugins { });
-
   powerline = with python3Packages; toPythonApplication powerline;
 
   ### DEVELOPMENT / COMPILERS
