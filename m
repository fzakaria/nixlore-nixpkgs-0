From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] treefmt: init typos check
Date: Sun, 26 Oct 2025 16:21:39 +0000
Message-ID: <455924.patch.e73d67f8c6dc@nixpkgs.nixlore.dev>
In-Reply-To: <455924@nixpkgs.nixlore.dev>
References: <455924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455924/commits/e73d67f8c6dc725c0bbf8c41cd1b04afdb424789
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/default.nix | 21 ++++++++++++++-
 ci/typos.toml  | 72 ++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 92 insertions(+), 1 deletion(-)
 create mode 100644 ci/typos.toml

diff --git a/ci/default.nix b/ci/default.nix
index 540a0faea0ab..b0a925413dfd 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -74,6 +74,25 @@ let
           package = pkgs.nixfmt;
         };
 
+        programs.typos = {
+          enable = true;
+          package = pkgs.typos;
+          configFile = "ci/typos.toml";
+        };
+        # By default includes everything, excludes should be in nix to override that
+        settings.formatter.typos.excludes = [
+          "pkgs/**"
+          "nixos/**" # TODO: continue
+          "nixos/modules/programs/singularity.nix" # TODO: rename option with typo
+          "**/*.diff"
+          "**/*.patch"
+          "lib/licenses.nix"
+          "nixos/modules/misc/ids.nix"
+          "maintainers/maintainer-list.nix"
+          "maintainers/team-list.nix"
+          "maintainers/github-teams.json"
+        ];
+
         programs.yamlfmt = {
           enable = true;
           settings.formatter = {
@@ -134,7 +153,7 @@ let
         };
 
         # TODO: Upstream this into treefmt-nix eventually:
-        #   https://github.com/numtide/treefmt-nix/issues/387
+        # https://github.com/numtide/treefmt-nix/issues/387
         settings.formatter.markdown-code-runner = {
           command = pkgs.lib.getExe pkgs.markdown-code-runner;
           options =
diff --git a/ci/typos.toml b/ci/typos.toml
new file mode 100644
index 000000000000..92b3d9346cc6
--- /dev/null
+++ b/ci/typos.toml
@@ -0,0 +1,72 @@
+[default]
+locale = "en"
+extend-ignore-re = [
+  # Custom ignore regex patterns: https://github.com/crate-ci/typos/blob/master/docs/reference.md#example-configurations
+  # See also: https://github.com/crate-ci/typos/issues/316
+  ".*(?:#|--|//|/*).*(?:spellchecker|typos):\\s?ignore[^\\n]*\\n",
+  ".*(?:spellchecker|typos):\\s?ignore-next-line[^\\n]*\\n[^\\n]*",
+
+  '(e|p)?name\s*[:=]\s*".*"',
+  'owner\s*[:=]\s*".*"',
+  'version\s*[:=]\s*".*"',
+  '(repo|rev|tag|url|homepage)\s*[:=]\s*".*"',
+  '(sha256|hash)\s*[:=]\s*".*"',
+  '(meta\.)?maintainers\s*[:=]\s*.*',
+  '(meta\.)?teams\s*[:=]\s*.*',
+  '(meta\.)?license\s*[:=]\s*.*',
+
+  '[c]?makeFlags\s*=\s*\[[^\]]*\]',
+  'nativeBuildInputs\s*=\s*\[[^\]]*\]',
+  'buildInputs\s*=\s*\[[^\]]*\]',
+  'propagatedBuildInputs\s*=\s*\[[^\]]*\]',
+  'dependencies\s*=\s*\[[^\]]*\]',
+
+  'fingerprint\s*[:=]\s*".*"', # maintainer key fingerprint
+
+  '(APP|API|SECRET|GH)_(KEY|TOKEN)\s*=\s*".*"',
+  '.*(i|I)d\s*[:=].*;',
+
+  # Addresses (hex, MAC, IPv6)
+  '0x[0-9a-fA-F]+',
+  '[0-9a-fA-F]{2}(:[0-9a-fA-F]{2}){5}',
+  '([0-9a-fA-F]{1,4}:){2,7}[0-9a-fA-F]{1,4}',
+  '\b[A-Z0-9]{64,}\b', # long key-like blobs
+
+  # typos in markdown, cant be caught by extend-ignore-words-re
+  'aks-preview', # azure-cli extension
+  'Big Sur', # macOS version
+  'itms-services://', # iOS distribution URL scheme
+  'cc-by-nc-nd-\d+(?:\.\d+)?', # license
+  'HashiCorp', # company name
+]
+extend-ignore-words-re = [
+  # package names with special characters
+  'ags',
+  '-hda', # qemu option
+
+  # systemd daemons
+  'systemd-importd',
+  'systemd-localed',
+
+  'ttest_rel', # python function
+]
+
+[default.extend-words]
+# package names
+mosquitto = "mosquitto"
+thumbnailers = "thumbnailers"
+facter = "facter"
+muc = "muc"
+merecat = "merecat"
+
+pn = "pn" # a lot of false positives
+nd = "nd" # network device
+hime = "hime" # input method
+splitted = "splitted" # haskell function
+GIR = "GIR" # gnome introspection repository
+HSI = "HSI" # facter hardware sub-class
+crypted = "crypted" # nixos option
+smtpd_helo_restrictions = "smtpd_helo_restrictions" # postfix option
+
+mport = "mport" # ssh term - TODO: ignore per package?
+kend = "kend" # key end - TODO: ignore per package?
