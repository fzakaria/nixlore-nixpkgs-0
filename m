From: "Success Kingsley" <successxodev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargonode: yank from registry
Date: Wed, 16 Jul 2025 03:30:44 +0000
Message-ID: <425666.patch.b6f9a6fb4de3@nixpkgs.nixlore.dev>
In-Reply-To: <425666@nixpkgs.nixlore.dev>
References: <425666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425666/commits/b6f9a6fb4de3358dbbe69032b2fd70ab91e04eb3
X-GitHub-Login: xosnrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargonode/package.nix | 46 ---------------------------
 1 file changed, 46 deletions(-)
 delete mode 100644 pkgs/by-name/ca/cargonode/package.nix

diff --git a/pkgs/by-name/ca/cargonode/package.nix b/pkgs/by-name/ca/cargonode/package.nix
deleted file mode 100644
index b69be19d552f..000000000000
--- a/pkgs/by-name/ca/cargonode/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargonode";
-  version = "0.1.3";
-
-  src = fetchFromGitHub {
-    owner = "xosnrdev";
-    repo = "cargonode";
-    tag = version;
-    hash = "sha256-O5+wAM99m1rgQpwz36mkHEU/FvGnY6hBCKPMIGXCeCU=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-dYOdnyKdzL93kuSTUb+1vRqfDgkZLymaEZo9FUrR1JI=";
-
-  checkFlags = [
-    # Skip test that requires network access
-    "--skip test_download_file"
-    "--skip test_extract_zip"
-    "--skip test_invalid_download_url"
-    "--skip test_create_package"
-    "--skip test_init_package"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  meta = {
-    description = "Unified tooling for Node.js";
-    mainProgram = "cargonode";
-    homepage = "https://github.com/xosnrdev/cargonode?tab=readme-ov-file#readme";
-    changelog = "https://github.com/xosnrdev/cargonode/blob/${version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
-    maintainers = with lib.maintainers; [ xosnrdev ];
-  };
-}
