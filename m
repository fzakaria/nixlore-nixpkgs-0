From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] pactorio: drop
Date: Thu, 01 Jan 2026 22:17:03 +0000
Message-ID: <476061.patch.bdf396d970db@nixpkgs.nixlore.dev>
In-Reply-To: <476061@nixpkgs.nixlore.dev>
References: <476061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476061/commits/bdf396d970db592d1b7297bb3edba2c4d4f08400
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pactorio/package.nix | 45 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/pa/pactorio/package.nix

diff --git a/pkgs/by-name/pa/pactorio/package.nix b/pkgs/by-name/pa/pactorio/package.nix
deleted file mode 100644
index fbd54eb5eb89..000000000000
--- a/pkgs/by-name/pa/pactorio/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  installShellFiles,
-  pkg-config,
-  bzip2,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "pactorio";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "figsoda";
-    repo = "pactorio";
-    rev = "v${version}";
-    sha256 = "sha256-3+irejeDltf7x+gyJxWBgvPgpQx5uU3DewU23Z4Nr/A=";
-  };
-
-  cargoHash = "sha256-1rqYp9OZ7hkZhrU813uBQAOZNdQ3j+OQdM6ia+t5cOc=";
-
-  nativeBuildInputs = [
-    installShellFiles
-    pkg-config
-  ];
-
-  buildInputs = [ bzip2 ];
-
-  postInstall = ''
-    installManPage artifacts/pactorio.1
-    installShellCompletion artifacts/pactorio.{bash,fish} --zsh artifacts/_pactorio
-  '';
-
-  GEN_ARTIFACTS = "artifacts";
-
-  meta = {
-    description = "Mod packager for factorio";
-    mainProgram = "pactorio";
-    homepage = "https://github.com/figsoda/pactorio";
-    changelog = "https://github.com/figsoda/pactorio/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mpl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9ab28f264f13..f5fdeda3b964 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1263,6 +1263,7 @@ mapAliases {
   ossec-server = throw "'ossec-server' has been removed due to lack of maintenance"; # Added 2025-11-08
   overrideLibcxx = throw "overrideLibcxx has been removed, as it was no longer used and Darwin now uses libc++ from the latest SDK; see the Nixpkgs 25.11 release notes for details"; # Added 2025-09-15
   overrideSDK = throw "overrideSDK has been removed as it was a legacy compatibility stub. See <https://nixos.org/manual/nixpkgs/stable/#sec-darwin-legacy-frameworks-overrides> for migration instructions"; # Added 2025-08-04
+  pactorio = throw "'pactorio' has been removed, as it has been unmaintained upstream since February 2024"; # Added 2026-01-01
   pacup = throw "'pacup' has been renamed to/replaced by 'perlPackages.pacup'"; # Converted to throw 2025-10-27
   PageEdit = throw "'PageEdit' has been renamed to/replaced by 'pageedit'"; # Converted to throw 2025-10-27
   pal = throw "pal has been removed, as it was broken"; # Added 2025-08-25
