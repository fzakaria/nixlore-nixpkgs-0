From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc/pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 06:57:10 +0000
Message-ID: <573917.patch.efbb5cc99ed0@nixpkgs.nixlore.dev>
In-Reply-To: <573917@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917/commits/efbb5cc99ed0c6ed99b9074c0b16d51c2abed1ea
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 doc/hooks/pkgConfigCheckHook.section.md       | 25 +++++++++++++++++++
 doc/nav.json                                  |  4 +++
 doc/redirects.json                            |  3 +++
 .../by-name/pk/pkgConfigCheckHook/package.nix |  5 ++++
 4 files changed, 37 insertions(+)
 create mode 100644 doc/hooks/pkgConfigCheckHook.section.md

diff --git a/doc/hooks/pkgConfigCheckHook.section.md b/doc/hooks/pkgConfigCheckHook.section.md
new file mode 100644
index 000000000000..747700a8f047
--- /dev/null
+++ b/doc/hooks/pkgConfigCheckHook.section.md
@@ -0,0 +1,25 @@
+# `pkgConfigCheckHook` {#pkgConfigCheckHook}
+
+This hook adds check to [`preInstallCheckHooks`](#ssec-installCheck-phase) that validates a package's `pkg-config` module(s).
+
+If this check fails, then the whole build will fail. A softer option is `testers.hasPkgConfigModules`.
+
+Use it like this:
+
+```nix
+{
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [
+    "xyzlib"
+    "abc"
+  ];
+}
+```
+
+The variables that this phase control are:
+
+- `dontPkgConfigCheck`: Disable adding this hook to the [`preInstallCheckHooks`](#ssec-installCheck-phase).
+- `dontPkgConfigCheckVersion`: Disable comparing the package's `.pc` version to its `$version` environment variable (passed by the derivation). Useful when upstream forgets to bump their `.pc` or uses a different version format.
+
+This check searches all outputs `lib/pkgconfig` and `share/pkgconfig` directories for `.pc` files.
diff --git a/doc/nav.json b/doc/nav.json
index 204af3d43ef8..92b3e8629753 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -557,6 +557,10 @@
                   "id": "pkg-config",
                   "file": "hooks/pkg-config.section.md"
                 },
+                {
+                  "id": "pkgconfigcheckhook",
+                  "file": "hooks/pkgConfigCheckHook.section.md"
+                },
                 {
                   "id": "postgresql-test-hook",
                   "file": "hooks/postgresql-test-hook.section.md"
diff --git a/doc/redirects.json b/doc/redirects.json
index 0f88cdc5182c..e0a41037217d 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -389,6 +389,9 @@
   "npm-install-hook-variables": [
     "index.html#npm-install-hook-variables"
   ],
+  "pkgConfigCheckHook": [
+    "index.html#pkgConfigCheckHook"
+  ],
   "pkgs-replacevars": [
     "index.html#pkgs-replacevars",
     "index.html#pkgs-substituteall",
diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/package.nix b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
index f021a4978ed4..bcc702baf8f5 100644
--- a/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
@@ -26,4 +26,9 @@ makeSetupHook {
         inherit lunasvg;
       };
   };
+
+  meta = {
+    description = "Validate pkg-config files";
+    license = lib.licenses.mit;
+  };
 } ./pkgConfigCheckHook.sh
