From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gradient: drop
Date: Thu, 15 Oct 2026 21:48:56 +0000
Message-ID: <574624.patch.1b47706d87f1@nixpkgs.nixlore.dev>
In-Reply-To: <574624@nixpkgs.nixlore.dev>
References: <574624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574624/commits/1b47706d87f1133fcad7ca6e1e024282d48cd84b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gradient/default.nix       | 56 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/development/python-modules/gradient/default.nix

diff --git a/pkgs/development/python-modules/gradient/default.nix b/pkgs/development/python-modules/gradient/default.nix
deleted file mode 100644
index 7b1242cf70b8..000000000000
--- a/pkgs/development/python-modules/gradient/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  hatch-fancy-pypi-readme,
-  httpx,
-  pydantic,
-  typing-extensions,
-  anyio,
-  distro,
-  sniffio,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "gradient";
-  version = "3.12.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "digitalocean";
-    repo = "gradient-python";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-2blzsP8KJfCbqBmoaWgQRCmiR5Dj3ofbd65fJqQpfAI=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.26.3" "hatchling"
-  '';
-
-  nativeBuildInputs = [
-    hatchling
-    hatch-fancy-pypi-readme
-  ];
-
-  dependencies = [
-    httpx
-    pydantic
-    typing-extensions
-    anyio
-    distro
-    sniffio
-  ];
-
-  pythonImportsCheck = [ "gradient" ];
-
-  meta = {
-    description = "Python API library for Gradient";
-    mainProgram = "gradient";
-    homepage = "https://github.com/digitalocean/gradient-python";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ thoughtpolice ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 220e45a84c01..4f07a5761c21 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -305,6 +305,7 @@ mapAliases {
   gpgme = gpg; # added 2026-06-26
   gplaycli = throw "'gplaycli' has been removed as it was broken and lacked maintenance"; # Added 2025-11-09
   gpy = throw "'gpy' has been removed as it is based on 'paramz', which was removed"; # added 2025-11-10
+  gradient = throw "'gradient' has been removed because it was archived upstream. Upstream strongly recommends to migrate to pydo."; # Added 2026-10-15
   gradient-utils = throw "'gradient-utils' has been removed because it was archived upstream and unused in tree."; # Added 2026-10-15
   gradient_statsd = throw "'gradient_statsd' has been renamed to/replaced by 'gradient-statsd'"; # Converted to throw 2025-10-29
   grapheme = throw "'grapheme' has been removed as it is unmaintained upstream. Consider using 'graphemeu' instead."; # Converted to throw 2025-12-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00259849c3e7..c5408ff15569 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7270,8 +7270,6 @@ self: super: with self; {
 
   grad-cam = callPackage ../development/python-modules/grad-cam { };
 
-  gradient = callPackage ../development/python-modules/gradient { };
-
   gradient-statsd = callPackage ../development/python-modules/gradient-statsd { };
 
   gradio = callPackage ../development/python-modules/gradio { };
