From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chart-studio: drop
Date: Thu, 12 Mar 2026 17:50:30 +0000
Message-ID: <499327.patch.677979eeaaa9@nixpkgs.nixlore.dev>
In-Reply-To: <499327@nixpkgs.nixlore.dev>
References: <499327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499327/commits/677979eeaaa9f31b922b88111d75077574fad39f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backend data service no longer exists, package unmaintained for over a year.
---
 .../python-modules/chart-studio/default.nix   | 54 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/development/python-modules/chart-studio/default.nix

diff --git a/pkgs/development/python-modules/chart-studio/default.nix b/pkgs/development/python-modules/chart-studio/default.nix
deleted file mode 100644
index c822d07d3318..000000000000
--- a/pkgs/development/python-modules/chart-studio/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  mock,
-  plotly,
-  requests,
-  retrying,
-  setuptools,
-  pytestCheckHook,
-}:
-
-buildPythonPackage {
-  pname = "chart-studio";
-  version = "1.1.0-unstable-2025-01-30";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "plotly";
-    repo = "chart-studio";
-    rev = "44c7c43be0fe7e031ec281c86ee7dae0efa0619e";
-    hash = "sha256-RekcZzUcunIqXOSriW+RvpLdvATQWTeRAiR8LFodfQg=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    plotly
-    requests
-    retrying
-  ];
-
-  nativeCheckInputs = [
-    mock
-    plotly
-    pytestCheckHook
-  ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  # most tests talk to a network service, so only run ones that don't do that.
-  enabledTestPaths = [
-    "chart_studio/tests/test_core"
-  ];
-
-  meta = {
-    description = "Utilities for interfacing with Plotly's Chart Studio service";
-    homepage = "https://github.com/plotly/chart-studio";
-    license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ sarahec ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e002522ff19a..abaac1a6eab4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -123,6 +123,7 @@ mapAliases {
   casbin = pycasbin; # added 2025-06-12
   cchardet = throw "'cchardet' has been renamed to/replaced by 'faust-cchardet'"; # Converted to throw 2025-10-29
   characteristic = throw "'characteristic' has been removed because it is no longer maintained upstream"; # Added 2026-01-14
+  chart-studio = throw "'chart-studio' has been removed as it is no longer maintained upstream"; # Added 2026-03-12
   cirq-rigetti = throw "cirq-rigetti was removed because it is no longer provided by upstream"; # added 2025-09-13
   class-registry = throw "'class-registry' has been renamed to/replaced by 'phx-class-registry'"; # Converted to throw 2025-10-29
   ColanderAlchemy = throw "'ColanderAlchemy' has been renamed to/replaced by 'colanderalchemy'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e613bcb3a50d..38918fa59c4d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2667,8 +2667,6 @@ self: super: with self; {
 
   charset-normalizer = callPackage ../development/python-modules/charset-normalizer { };
 
-  chart-studio = callPackage ../development/python-modules/chart-studio { };
-
   chat-downloader = callPackage ../development/python-modules/chat-downloader { };
 
   chatlas = callPackage ../development/python-modules/chatlas { };
