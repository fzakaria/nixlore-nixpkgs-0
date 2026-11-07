From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runoff: drop, as upstream deleted
Date: Sat, 07 Nov 2026 17:26:57 +0000
Message-ID: <584586.patch.3b399fa7dfa7@nixpkgs.nixlore.dev>
In-Reply-To: <584586@nixpkgs.nixlore.dev>
References: <584586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584586/commits/3b399fa7dfa71b316908221725e833af89068547
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runoff/package.nix | 52 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/ru/runoff/package.nix

diff --git a/pkgs/by-name/ru/runoff/package.nix b/pkgs/by-name/ru/runoff/package.nix
deleted file mode 100644
index acaa8902a64f..000000000000
--- a/pkgs/by-name/ru/runoff/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "runoff";
-  version = "3.1.0-unstable-2026-05-01";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Real-Fruit-Snacks";
-    repo = "Runoff";
-    rev = "fa566364f641fa0656654de2984919df0ddfc536";
-    hash = "sha256-E5mMI5f9FS4zqiQrMQ5A8OHjhV6vCmH2ZNgjpMr9Z18=";
-  };
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  dependencies = with python3.pkgs; [
-    click
-    neo4j
-    pyyaml
-    requests
-    rich
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytest-cov-stub
-    pytest-mock
-    pytestCheckHook
-    types-pyyaml
-    types-requests
-  ];
-
-  pythonImportsCheck = [ "runoff" ];
-
-  disabledTests = [
-    # rich.errors.MissingStyle: Failed to get style 'warn'...
-    "test_with_results"
-  ];
-
-  meta = {
-    description = "Active Directory security audit tool";
-    homepage = "https://github.com/Real-Fruit-Snacks/Runoff";
-    changelog = "https://github.com/Real-Fruit-Snacks/Runoff/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "runoff";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c497984c83d0..deb8121ed322 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2429,6 +2429,7 @@ mapAliases {
   runCommandNoCC = warnAlias "'runCommandNoCC' has been renamed to/replaced by 'runCommand'" runCommand; # Converted to warning 2025-10-28
   runCommandNoCCLocal = warnAlias "'runCommandNoCCLocal' has been renamed to/replaced by 'runCommandLocal'" runCommandLocal; # Converted to warning 2025-10-28
   runescape = throw "'runescape' was removed due to a lack of maintenance, insecure dependencies, and incompatibility with Jagex accounts. Please consider using 'bolt-launcher' instead."; # Added 2026-02-24
+  runoff = throw "'runoff' has been removed, as it was deleted upstream"; # Added 2026-11-07
   rust-hypervisor-firmware = throw "rust-hypervisor-firmware was removed, as it is no longer needed by Cloud Hypervisor and was broken"; # Added 2026-02-19
   rust-paddle-ocr = throw "'rust-paddle-ocr' has been renamed to/replaced by 'newbee-ocr'"; # Added 2026-10-19
   rust-synapse-state-compress = throw "'rust-synapse-state-compress' has been renamed to/replaced by 'rust-synapse-compress-state'"; # Converted to throw 2025-10-27
