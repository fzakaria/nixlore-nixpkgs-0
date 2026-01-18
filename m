From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu-lint: init at 0.1.1
Date: Sun, 18 Jan 2026 13:18:19 +0000
Message-ID: <481302.patch.b25559723009@nixpkgs.nixlore.dev>
In-Reply-To: <481302@nixpkgs.nixlore.dev>
References: <481302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481302/commits/b25559723009513e1b7b6ab67d5443f169ed113e
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nu-lint/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/nu/nu-lint/package.nix

diff --git a/pkgs/by-name/nu/nu-lint/package.nix b/pkgs/by-name/nu/nu-lint/package.nix
new file mode 100644
index 000000000000..f2f49e61be9f
--- /dev/null
+++ b/pkgs/by-name/nu/nu-lint/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitea,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+  stdenvNoCC,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu-lint";
+  version = "0.1.1";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "wvhulle";
+    repo = "nu-lint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RU+Jy0AMesQpvndjF29IlJb2gpV76lm0Fz0Fk/i6RYU=";
+  };
+
+  cargoHash = "sha256-NbjeOtvvJhk/27Jg/jthdSZ09n/j37J2Y+yAIiVUia4=";
+
+  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    # Avoids "couldn't find any valid shared libraries matching: ['libclang.dylib']" error on darwin in sandbox mode.
+    rustPlatform.bindgenHook
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  # NOTE: Disabled for version 0.1.1 outputs "0.1.0" when run `nu-lint --version` is run
+  doInstallCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linter for the Nu shell scripting language";
+    homepage = "https://codeberg.org/wvhulle/nu-lint";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    platforms = lib.platforms.all;
+    mainProgram = "nu-lint";
+  };
+})
