From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ledger-autosync: drop
Date: Tue, 26 Aug 2025 00:05:05 +0000
Message-ID: <436948.patch.178fd5d55ff8@nixpkgs.nixlore.dev>
In-Reply-To: <436948@nixpkgs.nixlore.dev>
References: <436948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436948/commits/178fd5d55ff83577f461924ff3c3014faf10f11a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/ledger-autosync/package.nix | 50 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/le/ledger-autosync/package.nix

diff --git a/pkgs/by-name/le/ledger-autosync/package.nix b/pkgs/by-name/le/ledger-autosync/package.nix
deleted file mode 100644
index 9f152a25f850..000000000000
--- a/pkgs/by-name/le/ledger-autosync/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  fetchFromGitHub,
-  ledger,
-  hledger,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "ledger-autosync";
-  version = "1.2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "egh";
-    repo = "ledger-autosync";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-bbFjDdxYr85OPjdvY3JYtCe/8Epwi+8JN60PKVKbqe0=";
-  };
-
-  build-system = with python3Packages; [ poetry-core ];
-
-  dependencies = with python3Packages; [
-    ofxclient
-    ofxparse
-  ];
-
-  nativeCheckInputs = [
-    hledger
-    ledger
-    python3Packages.ledger
-    python3Packages.pytestCheckHook
-  ];
-
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
-    # keyring.errors.KeyringError: Can't get password from keychain: (-50, 'Unknown Error')
-    # keyring.backends.macOS.api.Error: (-50, 'Unknown Error')
-    "tests/test_cli.py"
-    "tests/test_weird_ofx.py"
-  ];
-
-  meta = {
-    homepage = "https://github.com/egh/ledger-autosync";
-    changelog = "https://github.com/egh/ledger-autosync/releases/tag/v${finalAttrs.version}";
-    description = "OFX/CSV autosync for ledger and hledger";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ eamsden ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 89baadcde884..a25a4e4f2a34 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1310,6 +1310,7 @@ mapAliases {
   leaf = throw "'leaf' has been removed as it is unmaintained. Consider using 'fastfetch' instead"; # Added 2026-04-24
   leafnode = throw "'leafnode' has been removed as it is unmaintained and depends on EOL library PCRE. Consider using leafnode1 instead"; # Added 2026-07-30
   ledger-agent = throw "ledger-agent has been removed because upstream dropped Ledger support"; # Added 2026-03-11
+  ledger-autosync = throw "ledger-autosync has been removed because ofxclient was dropped"; # Added 2026-08-14
   ledger_agent = throw "ledger-agent has been removed because upstream dropped Ledger support"; # Added 2026-03-11
   lepton = throw "'lepton' has been removed as it is archived upstream and has known vulnerabilities (CVE-2022-4104). Consider using 'lepton-jpeg-util' instead"; # Added 2026-06-29
   lesstif = throw "'lesstif' has been removed due to its being broken and unmaintained upstream. Consider using 'motif' instead."; # Added 2025-06-09
