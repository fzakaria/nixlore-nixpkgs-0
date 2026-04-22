From: "tgi74000" <tgi74@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boat-cli: init at 0.9.1
Date: Wed, 22 Apr 2026 11:49:31 +0000
Message-ID: <512362.patch.8c166272d0c3@nixpkgs.nixlore.dev>
In-Reply-To: <512362@nixpkgs.nixlore.dev>
References: <512362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512362/commits/8c166272d0c32e0083bc215c2b16f19dfcb8bcf2
X-GitHub-Login: tgi74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boat-cli/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/bo/boat-cli/package.nix

diff --git a/pkgs/by-name/bo/boat-cli/package.nix b/pkgs/by-name/bo/boat-cli/package.nix
new file mode 100644
index 000000000000..a480cdb8be70
--- /dev/null
+++ b/pkgs/by-name/bo/boat-cli/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+  rustPlatform,
+  sqlite,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "boat-cli";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "coko7";
+    repo = "boat-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+QhW7QWBoDzSNzkHotNLg/dnolSd3uK/IcDPnzVKBbI=";
+  };
+
+  cargoHash = "sha256-rfZbOeOoBWMp232vXVeKtQz3LP5IloIBZS0OWkN8Fys=";
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [
+    sqlite
+  ];
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Basic Opinionated Activity Tracker, a command line interface inspired by bartib.";
+    homepage = "https://github.com/coko7/boat-cli";
+    changelog = "https://github.com/coko7/boat-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tgi74 ];
+    mainProgram = "boat";
+  };
+})
