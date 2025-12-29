From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bob: drop
Date: Mon, 29 Dec 2025 07:19:06 +0000
Message-ID: <474983.patch.1f82ed8033c4@nixpkgs.nixlore.dev>
In-Reply-To: <474983@nixpkgs.nixlore.dev>
References: <474983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474983/commits/1f82ed8033c434222c2478c4dbc66c69b3ce21f2
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There wasn't any reaction on https://github.com/benchkram/bob/pull/387

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/bo/bob/package.nix | 62 ---------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 62 deletions(-)
 delete mode 100644 pkgs/by-name/bo/bob/package.nix

diff --git a/pkgs/by-name/bo/bob/package.nix b/pkgs/by-name/bo/bob/package.nix
deleted file mode 100644
index f4bb17388f58..000000000000
--- a/pkgs/by-name/bo/bob/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  fetchpatch,
-}:
-
-buildGoModule rec {
-  pname = "bob";
-  version = "0.8.2";
-
-  src = fetchFromGitHub {
-    owner = "benchkram";
-    repo = "bob";
-    tag = version;
-    hash = "sha256-zmWfOLBb+GWw9v6LdCC7/WaP1Wz7UipPwqkmI1+rG8Q=";
-  };
-
-  patches = [
-    # Fix vulnerable dependencies
-    # Backport of https://github.com/benchkram/bob/pull/387
-    (fetchpatch {
-      url = "https://github.com/benchkram/bob/commit/5020e6fafbfbcb1b3add5d936886423ce882793d.patch";
-      hash = "sha256-if1ZErI0Un7d26eOkYSkEa87+VTRcEtF6JbsJYOHpHE=";
-    })
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.Version=${version}"
-  ];
-
-  vendorHash = "sha256-u0nFaTQWU9O7A/RAhGaLcBka+YNGjSlpycDF8TLQALw=";
-
-  excludedPackages = [
-    "example/server-db"
-    "test/e2e"
-    "tui-example"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd bob \
-      --bash <($out/bin/bob completion) \
-      --zsh <($out/bin/bob completion -z)
-  '';
-
-  # tests require network access
-  doCheck = false;
-
-  meta = {
-    description = "Build system for microservices";
-    mainProgram = "bob";
-    homepage = "https://bob.build";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ zuzuleinen ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 888110df1f1d..5267491438bc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -368,6 +368,7 @@ mapAliases {
   blockbench-electron = throw "'blockbench-electron' has been renamed to/replaced by 'blockbench'"; # Converted to throw 2025-10-27
   bloomeetunes = throw "bloomeetunes is unmaintained and has been removed"; # Added 2025-08-26
   bmap-tools = throw "'bmap-tools' has been renamed to/replaced by 'bmaptool'"; # Converted to throw 2025-10-27
+  bob = throw "'bob' has been removed as it is unmaintained upstream and has vulnerable dependencies."; # Added 2025-12-29
   botan2 = throw "botan2 has been removed as it is EOL"; # Added 2025-10-20
   bower2nix = throw "bower2nix has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
   brasero-original = throw "'brasero-original' has been renamed to/replaced by 'brasero-unwrapped'"; # Converted to throw 2025-10-27
