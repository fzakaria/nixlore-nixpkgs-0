From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swagger-cli: drop
Date: Thu, 23 Apr 2026 19:51:19 +0000
Message-ID: <512888.patch.05dfcf906211@nixpkgs.nixlore.dev>
In-Reply-To: <512888@nixpkgs.nixlore.dev>
References: <512888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512888/commits/05dfcf90621107bb5ec7e104becd8f2404a009c7
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swagger-cli/package.nix | 35 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/sw/swagger-cli/package.nix

diff --git a/pkgs/by-name/sw/swagger-cli/package.nix b/pkgs/by-name/sw/swagger-cli/package.nix
deleted file mode 100644
index 6edc192d6741..000000000000
--- a/pkgs/by-name/sw/swagger-cli/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "swagger-cli";
-  version = "4.0.4";
-
-  src = fetchFromGitHub {
-    owner = "APIDevTools";
-    repo = "swagger-cli";
-    rev = "v${version}";
-    sha256 = "sha256-WgzfSd57vRwa1HrSgNxD0F5ckczBkOaVmrEZ9tMAcRA=";
-  };
-
-  npmDepsHash = "sha256-go9eYGCZmbwRArHVTVa6mxL+kjvBcrLxKw2iVv0a5hY=";
-
-  buildPhase = ''
-    npm run bump
-  '';
-
-  postInstall = ''
-    find $out/lib/node_modules -xtype l -delete
-  '';
-
-  meta = {
-    description = "Swagger 2.0 and OpenAPI 3.0 command-line tool";
-    homepage = "https://apitools.dev/swagger-cli/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
-    mainProgram = "swagger-cli";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 86ff9d86da7a..74a459a83f4b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1920,6 +1920,7 @@ mapAliases {
   superTuxKart = warnAlias "'superTuxKart' has been renamed to 'supertuxkart'" supertuxkart; # Added 2026-02-12
   surge-XT = warnAlias "'surge-XT' has been renamed to 'surge-xt'" surge-xt; # Added 2026-02-12
   svt-av1-psy = warnAlias "'svt-av1-psy' has been replaced by 'svt-av1-psyex'" svt-av1-psyex; # Added 2026-01-10
+  swagger-cli = throw "'swagger-cli' has been removed as it is broken and unmaintained. Upstream suggests using 'redocly' instead"; # Added 2026-04-23
   swig4 = throw "'swig4' has been renamed to/replaced by 'swig'"; # Converted to throw 2025-10-27
   swiProlog = throw "'swiProlog' has been renamed to/replaced by 'swi-prolog'"; # Converted to throw 2025-10-27
   swiPrologWithGui = throw "'swiPrologWithGui' has been renamed to/replaced by 'swi-prolog-gui'"; # Converted to throw 2025-10-27
