From: "LodWKobku" <lodwkobku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] python3Packages.slackify-markdown: init at 0.2.4
Date: Thu, 25 Jun 2026 11:24:40 +0000
Message-ID: <535249.patch.7515222b6eb6@nixpkgs.nixlore.dev>
In-Reply-To: <535249@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249/commits/7515222b6eb63e526b20812ace67021161899fff
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../slackify-markdown/default.nix             | 54 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/slackify-markdown/default.nix

diff --git a/pkgs/development/python-modules/slackify-markdown/default.nix b/pkgs/development/python-modules/slackify-markdown/default.nix
new file mode 100644
index 000000000000..fc74a74795c9
--- /dev/null
+++ b/pkgs/development/python-modules/slackify-markdown/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  # Build system
+  setuptools,
+  wheel,
+  # Dependencies
+  markdown-it-py,
+  # Tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "slackify-markdown";
+  version = "0.2.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "thesmallstar";
+    repo = "slackify-markdown-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w5oldcu0oVvZe/dEfm2rdeSwU38K27EAUme1gCZA3ak=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    markdown-it-py
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [
+    "slackify_markdown"
+  ];
+  enabledTestPaths = [
+    "tests/"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Convert Markdown to Slack compatible markdown";
+    homepage = "https://github.com/thesmallstar/slackify-markdown-python";
+    changelog = "https://github.com/thesmallstar/slackify-markdown-python/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ LodWKobku ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7d453a429dab..39dd35b5823b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -731,6 +731,7 @@ mapAliases {
   sip_4 = throw "'sip_4' has been renamed to/replaced by 'sip4'"; # Converted to throw 2025-10-29
   sipsimple = lib.warnOnInstantiate "'sipsimple' has been renamed to 'python3-sipsimple' to fit upstream naming" python3-sipsimple; # added 2026-01-05
   slackclient = throw "'slackclient' has been renamed to/replaced by 'slack-sdk'"; # Converted to throw 2025-10-29
+  slackify-markdown-python = throw "'slackify-markdown-python' has been renamed to/replaced by 'slackify-markdown'"; # added 2026-06-25
   sleekxmpp = throw "'sleekxmpp' has been removed because it was deprecated in favor of 'slixmpp'"; # added 2026-01-19
   slicedimage = throw "'slicedimage' has been removed because it was unused"; # Added 2026-08-14
   slugid = throw "'slugid' has been removed as it was deprecated upstream."; # Added 2026-09-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4b5051689840..2d0fabacb159 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19356,6 +19356,8 @@ self: super: with self; {
 
   slack-sdk = callPackage ../development/python-modules/slack-sdk { };
 
+  slackify-markdown = callPackage ../development/python-modules/slackify-markdown { };
+
   slapd = callPackage ../development/python-modules/slapd { };
 
   sleekxmppfs = callPackage ../development/python-modules/sleekxmppfs { };
