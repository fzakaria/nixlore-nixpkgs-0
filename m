From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redoc-cli: drop
Date: Thu, 02 Oct 2025 00:22:33 +0000
Message-ID: <447857.patch.711b75a65b45@nixpkgs.nixlore.dev>
In-Reply-To: <447857@nixpkgs.nixlore.dev>
References: <447857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447857/commits/711b75a65b45fedcfa4bead79301c13229c9ca5e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced by redocly, has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 pkgs/by-name/re/redoc-cli/package.nix | 37 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/re/redoc-cli/package.nix

diff --git a/pkgs/by-name/re/redoc-cli/package.nix b/pkgs/by-name/re/redoc-cli/package.nix
deleted file mode 100644
index 15d3e4f84dad..000000000000
--- a/pkgs/by-name/re/redoc-cli/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "redoc-cli";
-  version = "0.13.21";
-
-  src = fetchFromGitHub {
-    owner = "Redocly";
-    repo = "redoc";
-    rev = "d3ac16f4774ae5b5f698b4e8f4c1d3f5a009d361";
-    hash = "sha256-LmNb+m1Ng/53SPUqrr/AmxNMiWsrMGCKow0DW/9t3Do=";
-  };
-
-  sourceRoot = "${src.name}/cli";
-
-  npmDepsHash = "sha256-XL4D7+hb0zOxAr/aRo2UOg4UOip3oewbffsnkFddmWw=";
-
-  postPatch = ''
-    ln -s npm-shrinkwrap.json package-lock.json
-  '';
-
-  dontNpmBuild = true;
-
-  meta = {
-    description = "OpenAPI/Swagger-generated API Reference Documentation";
-    homepage = "https://github.com/Redocly/redoc/tree/redoc-cli/cli";
-    license = lib.licenses.mit;
-    mainProgram = "redoc-cli";
-    maintainers = with lib.maintainers; [ veehaitch ];
-    # https://github.com/NixOS/nixpkgs/issues/272217
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1911c58b7e7c..ed86d33d7d69 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2233,6 +2233,7 @@ mapAliases {
   rapidjson-unstable = lib.warnOnInstantiate "'rapidjson-unstable' has been renamed to 'rapidjson'" rapidjson; # Added 2024-07-28
   rargs = throw "'rargs' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   rebazel = throw "'rebazel' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
+  redoc-cli = throw "'redoc-cli' been removed because it has been marked as broken since at least November 2024. Consider using 'redocly' instead."; # Added 2025-10-01
   redocly-cli = redocly; # Added 2024-04-14
   redpanda = redpanda-client; # Added 2023-10-14
   redpanda-server = throw "'redpanda-server' has been removed because it was broken for a long time"; # Added 2024-06-10
