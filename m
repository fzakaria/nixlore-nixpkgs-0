From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asciinema-automation: drop
Date: Thu, 07 May 2026 16:24:03 +0000
Message-ID: <517748.patch.2d41ad2cf461@nixpkgs.nixlore.dev>
In-Reply-To: <517748@nixpkgs.nixlore.dev>
References: <517748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517748/commits/2d41ad2cf461a8452cc95ad34b47cefaf20b553e
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../as/asciinema-automation/package.nix       | 49 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/as/asciinema-automation/package.nix

diff --git a/pkgs/by-name/as/asciinema-automation/package.nix b/pkgs/by-name/as/asciinema-automation/package.nix
deleted file mode 100644
index c8e5d8690ad4..000000000000
--- a/pkgs/by-name/as/asciinema-automation/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  asciinema,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "asciinema-automation";
-  version = "0.2.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "PierreMarchand20";
-    repo = "asciinema_automation";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-VfIr7w/5hQwr6XYuC3f8h71uScr0lBdx6PyO1hpiZhA=";
-  };
-
-  nativeBuildInputs = [
-    python3.pkgs.setuptools
-    python3.pkgs.wheel
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    asciinema
-    pexpect
-  ];
-
-  optional-dependencies = with python3.pkgs; {
-    dev = [
-      mypy
-      pytest
-      ruff
-      types-pexpect
-    ];
-  };
-
-  pythonImportsCheck = [ "asciinema_automation" ];
-
-  meta = {
-    changelog = "https://github.com/PierreMarchand20/asciinema_automation/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    description = "CLI utility to automate asciinema recordings";
-    homepage = "https://github.com/PierreMarchand20/asciinema_automation";
-    license = lib.licenses.mit;
-    mainProgram = "asciinema-automation";
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 32bbc8d64876..1e991abd5365 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -331,6 +331,7 @@ mapAliases {
   artichoke = throw "artichoke has been removed due to being archived upstream."; # Added 2025-11-04
   artim-dark = aritim-dark; # Added 2025-07-27
   artyFX = openav-artyfx; # Added 2026-02-08
+  asciinema-automation = throw "'asciinema-automation' has been removed as it doesn't work with asciinema version 3+"; # Added 2026-05-07
   asciinema_3 = warnAlias "'asciinema_3' has been renamed to 'asciinema'" asciinema; # Added 2026-05-07
   aseprite-unfree = throw "'aseprite-unfree' has been renamed to/replaced by 'aseprite'"; # Converted to throw 2025-10-27
   asio_1_10 = throw "'asio_1_10' has been removed as it is outdated and unused. Use 'asio' instead"; # Added 2025-12-03
