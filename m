From: "X" <164530146+xscriptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfetch: init at 1.0.1
Date: Fri, 25 Sep 2026 15:40:19 +0000
Message-ID: <566894.patch.9f39b86cf47f@nixpkgs.nixlore.dev>
In-Reply-To: <566894@nixpkgs.nixlore.dev>
References: <566894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566894/commits/9f39b86cf47f47a5772d8c976d722d5d0129f5e8
X-GitHub-Login: xscriptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 ++++
 pkgs/by-name/xf/xfetch/package.nix | 45 ++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/xf/xfetch/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6d26cf7b7477..267d70c2d312 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -32371,6 +32371,12 @@
     githubId = 47603387;
     name = "Mihók Martin";
   };
+  xscriptor = {
+    email = "x@xscriptor.com";
+    github = "xscriptor";
+    githubId = 164530146;
+    name = "xscriptor";
+  };
   xsteadfastx = {
     email = "marvin@xsteadfastx.org";
     github = "xsteadfastx";
diff --git a/pkgs/by-name/xf/xfetch/package.nix b/pkgs/by-name/xf/xfetch/package.nix
new file mode 100644
index 000000000000..13ff0dda046a
--- /dev/null
+++ b/pkgs/by-name/xf/xfetch/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  testers,
+  coreutils,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xfetch";
+  version = "1.0.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "xfetch-cli";
+    repo = "xfetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5RBo7T/56ii/NjBi451sh49QXuelNCabxXhPrqjy50c=";
+  };
+
+  cargoHash = "sha256-6P8G57PNGMjEooEenx3M0YnMx4EKnI7WzUZqJ3Zs2Bk=";
+
+  nativeCheckInputs = [ coreutils ];
+
+  preCheck = ''
+    export HOME="$TMPDIR"
+    export XDG_CACHE_HOME="$TMPDIR/.cache"
+    export XDG_CONFIG_HOME="$TMPDIR/.config"
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Fast, customizable system information fetch tool for the terminal";
+    homepage = "https://github.com/xfetch-cli/xfetch";
+    changelog = "https://github.com/xfetch-cli/xfetch/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "xfetch";
+    maintainers = with lib.maintainers; [ xscriptor ];
+    platforms = lib.platforms.all;
+  };
+})
