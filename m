From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] limbo: rename to turso
Date: Sat, 18 Oct 2025 01:06:18 +0000
Message-ID: <453092.patch.39581a0fe615@nixpkgs.nixlore.dev>
In-Reply-To: <453092@nixpkgs.nixlore.dev>
References: <453092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453092/commits/39581a0fe6155ad6bdc5cc0818e1fdff3e62c2e1
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limbo/package.nix   | 41 -----------------------------
 pkgs/by-name/tu/tursodb/package.nix | 41 +++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix          |  1 +
 3 files changed, 42 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/li/limbo/package.nix
 create mode 100644 pkgs/by-name/tu/tursodb/package.nix

diff --git a/pkgs/by-name/li/limbo/package.nix b/pkgs/by-name/li/limbo/package.nix
deleted file mode 100644
index 306962ff40dc..000000000000
--- a/pkgs/by-name/li/limbo/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  versionCheckHook,
-  nix-update-script,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "limbo";
-  version = "0.0.14";
-
-  src = fetchFromGitHub {
-    owner = "tursodatabase";
-    repo = "limbo";
-    tag = "v${version}";
-    hash = "sha256-t3bIW+HuuZzj3NOw2lnTZw9qxj7lGWtR8RbZF0rVbQ4=";
-  };
-
-  cargoHash = "sha256-DDUl/jojhDmSQY7iI/Dn+Lg4eNuNhj8jyakPtgg4d2k=";
-
-  cargoBuildFlags = [
-    "-p"
-    "limbo"
-  ];
-  cargoTestFlags = cargoBuildFlags;
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-  versionCheckProgramArg = "--version";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Interactive SQL shell for Limbo";
-    homepage = "https://github.com/tursodatabase/limbo";
-    changelog = "https://github.com/tursodatabase/limbo/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ nartsiss ];
-    mainProgram = "limbo";
-  };
-}
diff --git a/pkgs/by-name/tu/tursodb/package.nix b/pkgs/by-name/tu/tursodb/package.nix
new file mode 100644
index 000000000000..f0d1e1394d63
--- /dev/null
+++ b/pkgs/by-name/tu/tursodb/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tursodb";
+  version = "0.0.14";
+
+  src = fetchFromGitHub {
+    owner = "tursodatabase";
+    repo = "turso";
+    tag = "v${version}";
+    hash = "sha256-t3bIW+HuuZzj3NOw2lnTZw9qxj7lGWtR8RbZF0rVbQ4=";
+  };
+
+  cargoHash = "sha256-DDUl/jojhDmSQY7iI/Dn+Lg4eNuNhj8jyakPtgg4d2k=";
+
+  cargoBuildFlags = [
+    "-p"
+    "turso_cli"
+  ];
+  cargoTestFlags = cargoBuildFlags;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interactive SQL shell for Turso";
+    homepage = "https://github.com/tursodatabase/turso";
+    changelog = "https://github.com/tursodatabase/turso/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nartsiss ];
+    mainProgram = "tursodb";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8cf4433b21b4..af7b786208b3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -839,6 +839,7 @@ mapAliases {
   lightly-qt = throw "'lightly-qt' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   ligo = throw "ligo has been removed from nixpkgs for lack of maintainance"; # Added 2025-06-03
   lima-bin = warnAlias "lima-bin has been replaced by lima" lima; # Added 2025-05-13
+  limbo = warnAlias "limbo has been renamed to turso" turso; # Added 2025-11-07
   lincity_ng = warnAlias "lincity_ng has been renamed to lincity-ng" lincity-ng; # Added 2025-10-09
   linphone = linphonePackages.linphone-desktop; # Added 2025-09-20
   linux-libre = throw "linux_libre has been removed due to lack of maintenance"; # Added 2025-10-01
