From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgt-calc: 1.14.0-unstable-2026-02-23 -> 2.0.0
Date: Sat, 21 Mar 2026 22:43:06 +0000
Message-ID: <502052.patch.f3c0874d7c75@nixpkgs.nixlore.dev>
In-Reply-To: <502052@nixpkgs.nixlore.dev>
References: <502052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502052/commits/f3c0874d7c753425c2928d686b15b56d6ad3822b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgt-calc/package.nix | 26 +++++---------------------
 1 file changed, 5 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
index f2084bb7fc0a..700ead59662e 100644
--- a/pkgs/by-name/cg/cgt-calc/package.nix
+++ b/pkgs/by-name/cg/cgt-calc/package.nix
@@ -7,35 +7,18 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cgt-calc";
-  # Includes updates to use pyrate-limiter v4 that are not released yet
-  # unfortunately.
-  version = "1.14.0-unstable-2026-02-23";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KapJI";
     repo = "capital-gains-calculator";
-    rev = "3326514c8e99904eeeda676948c4404da6fe1adc";
-    hash = "sha256-6iOlDNlpfCrbRCxEJsRYw6zqOehv/buVN+iU6J6CtIk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KPzADW+n82X08IMfSIl5JyYPm8fxbbowud8sBdUxRgA=";
   };
 
-  pythonRelaxDeps = [
-    # The built wheel holds an upper bound requirement for the version of these
-    # dependenceis, while pyproject.toml doesn't. Upstream's `uv.lock` even
-    # uses yfinance 1.2.0 . See:
-    # https://github.com/KapJI/capital-gains-calculator/pull/744
-    "defusedxml"
-    "yfinance"
-  ];
-  pythonRemoveDeps = [
-    # Upstream's uv.lock doesn't reference this dependency, and lists
-    # pyrate-limiter instead. The built wheel from some reason requests it
-    # never the less.
-    "requests-ratelimiter"
-  ];
-
   build-system = with python3Packages; [
-    poetry-core
+    uv-build
   ];
 
   dependencies = with python3Packages; [
@@ -46,6 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyrate-limiter
     types-requests
     yfinance
+    colorama
   ];
 
   makeWrapperArgs = lib.optionals withTeXLive [
