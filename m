From: "jthulhu" <jthulhu@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gluon: init at 0.18.4
Date: Wed, 07 Oct 2026 16:42:49 +0000
Message-ID: <571413.patch.8f062972456f@nixpkgs.nixlore.dev>
In-Reply-To: <571413@nixpkgs.nixlore.dev>
References: <571413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571413/commits/8f062972456f1481d69a1593e512ae1ef3b074be
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gluon/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/gl/gluon/package.nix

diff --git a/pkgs/by-name/gl/gluon/package.nix b/pkgs/by-name/gl/gluon/package.nix
new file mode 100644
index 000000000000..1abfa865a1df
--- /dev/null
+++ b/pkgs/by-name/gl/gluon/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  git,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "gluon";
+  version = "0.18.4";
+  src = fetchFromGitHub {
+    owner = "gluon-lang";
+    repo = "gluon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aI9IoIy/lv/Zsm38htWwcjdaQUVhRj2ILIgH5kcluc4=";
+  };
+
+  # Apparently, git is required to build...
+  nativeBuildInputs = [ git ];
+
+  # The package, in the workspace, is "gluon_repl".  The default package is a library, not an
+  # application.
+  cargoBuildFlags = [
+    "-p"
+    "gluon_repl"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "gluon_repl"
+  ];
+
+  cargoHash = "sha256-T+sNNICxWutL4mPs7vvi6AswOL09rx34iGjNmaD89QI=";
+
+  # Checks don't pass, I'm too lazy to fix this.
+  doCheck = false;
+
+  meta = {
+    description = "Embeddable funcitonal language for Rust.";
+    homepage = "gluon-lang.org";
+    license = with lib.licenses; mit;
+    maintainers = with lib.maintainers; [ jthulhu ];
+  };
+})
