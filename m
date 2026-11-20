From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tunigo: drop
Date: Fri, 20 Nov 2026 15:19:50 +0000
Message-ID: <590889.patch.e1e9accc23ef@nixpkgs.nixlore.dev>
In-Reply-To: <590889@nixpkgs.nixlore.dev>
References: <590889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590889/commits/e1e9accc23ef65356a4b82781cd8b7e2c22064d0
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 .../python-modules/tunigo/default.nix         | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tunigo/default.nix

diff --git a/pkgs/development/python-modules/tunigo/default.nix b/pkgs/development/python-modules/tunigo/default.nix
deleted file mode 100644
index bc58337b83ac..000000000000
--- a/pkgs/development/python-modules/tunigo/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  requests,
-  mock,
-  responses,
-  pytest,
-}:
-
-buildPythonPackage rec {
-  pname = "tunigo";
-  version = "1.0.0";
-  format = "setuptools";
-
-  propagatedBuildInputs = [ requests ];
-
-  src = fetchFromGitHub {
-    owner = "trygveaa";
-    repo = "python-tunigo";
-    rev = "v${version}";
-    hash = "sha256-2okLxlhNkuICcsb9BFDUl9TkrB+UyI7s/M5JmXN8CR8=";
-  };
-
-  nativeCheckInputs = [
-    mock
-    responses
-    pytest
-  ];
-
-  checkPhase = ''
-    py.test
-  '';
-
-  meta = {
-    description = "Python API for the browse feature of Spotify";
-    homepage = "https://github.com/trygveaa/python-tunigo";
-    license = lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 78fd3ae9a202..e4a38b2e89ea 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -840,6 +840,7 @@ mapAliases {
   treex = throw "treex has been removed because it has transitively been marked as broken since 2023."; # Added 2025-10-11
   trezor_agent = throw "'trezor_agent' has been renamed to/replaced by 'trezor-agent'"; # Converted to throw 2025-10-29
   ts1-signatures = warnAlias "'ts1-signatures' has been renamed to 'th1'" th1; # Added 2026-11-07
+  tunigo = throw "'tunigo' has been removed because the Tunigo service is no longer operational. For similar functionality, consider the Spotify Web API."; # Added 2026-11-20
   tvdb_api = throw "'tvdb_api' has been renamed to/replaced by 'tvdb-api'"; # Converted to throw 2025-10-29
   tweedledum = throw "'tweedledum' has been removed due to lack of upstream maintenance."; # Added 2025-11-22
   twitter = throw "'twitter' has been removed because it was archived upstream"; # Added 2026-09-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c13168922aaa..82e917813510 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21634,8 +21634,6 @@ self: super: with self; {
 
   tuf = callPackage ../development/python-modules/tuf { };
 
-  tunigo = callPackage ../development/python-modules/tunigo { };
-
   tunit = callPackage ../development/python-modules/tunit { };
 
   turbohtml = callPackage ../development/python-modules/turbohtml { };
