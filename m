From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argo-expr: drop
Date: Thu, 08 Oct 2026 13:41:01 +0000
Message-ID: <571731.patch.9f002e9bb269@nixpkgs.nixlore.dev>
In-Reply-To: <571731@nixpkgs.nixlore.dev>
References: <571731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571731/commits/9f002e9bb2694f6742f1a4ecd6127a01bdf062b0
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not longer maintained upstream since three years.
---
 pkgs/by-name/ar/argo-expr/package.nix | 36 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/ar/argo-expr/package.nix

diff --git a/pkgs/by-name/ar/argo-expr/package.nix b/pkgs/by-name/ar/argo-expr/package.nix
deleted file mode 100644
index 6f28f38b18de..000000000000
--- a/pkgs/by-name/ar/argo-expr/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  versionCheckHook,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "argo-expr";
-  version = "1.1.3";
-
-  src = fetchFromGitHub {
-    owner = "blacha";
-    repo = "argo-expr";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-XQnPFzT3PRmKeAQXLzBE5R2VvXotzxmsq+u9u5iE1QA=";
-  };
-
-  vendorHash = "sha256-HGmJVxmAj9ijsWX+qJ7J9l3uO7WvXtRU2gvx2G7N7/M=";
-
-  ldflags = [ "-X main.Version=v${finalAttrs.version}" ];
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
-  doInstallCheck = true;
-
-  meta = {
-    description = "Argo expression tester";
-    homepage = "https://github.com/blacha/argo-expr";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ l0b0 ];
-    mainProgram = "argo-expr";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1d272a3d725b..b5f334360f36 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -346,6 +346,7 @@ mapAliases {
   arduinoOTA = warnAlias "'arduinoOTA' has been renamed to 'arduino-ota'" arduino-ota; # Added 2026-02-08
   arena = throw "'arena' has been removed because it relies on gtk2 and appears unmaintained upstream."; # Added 2026-08-08
   argo = throw "'argo' has been renamed to/replaced by 'argo-workflows'"; # Converted to throw 2025-10-27
+  argo-expr = throw "'argo-expr' has been removed since the application has been unmaintained upstream since July 2023"; # Added 2026-10-08
   aria = throw "'aria' has been renamed to/replaced by 'aria2'"; # Converted to throw 2025-10-27
   arrayfire = throw "arrayfire was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   artha = throw "'artha' has been removed, as the packaged GTK 2 application is unmaintained upstream. Consider using 'wordnet' instead."; # Added 2026-05-22
