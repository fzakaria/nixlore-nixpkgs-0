From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.advocate: remove
Date: Tue, 30 Jun 2026 12:39:36 +0000
Message-ID: <537041.patch.31b4a9194d23@nixpkgs.nixlore.dev>
In-Reply-To: <537041@nixpkgs.nixlore.dev>
References: <537041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537041/commits/31b4a9194d23a75ee6b62b24eee5a6fa889c062b
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing depends on it anymore and the repo has been archived since 2023.
---
 .../python-modules/advocate/default.nix       | 47 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/advocate/default.nix

diff --git a/pkgs/development/python-modules/advocate/default.nix b/pkgs/development/python-modules/advocate/default.nix
deleted file mode 100644
index 6caf1fff64c4..000000000000
--- a/pkgs/development/python-modules/advocate/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  ndg-httpsclient,
-  netifaces,
-  pyasn1,
-  pyopenssl,
-  requests,
-  six,
-  urllib3,
-}:
-
-buildPythonPackage rec {
-  pname = "advocate";
-  version = "1.0.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "JordanMilne";
-    repo = "advocate";
-    rev = "v${version}";
-    hash = "sha256-opObkjkad+yrLE2b7DULHjGuNeVhu4fEmSavgA39YPw=";
-  };
-
-  propagatedBuildInputs = [
-    ndg-httpsclient
-    netifaces
-    pyasn1
-    pyopenssl
-    requests
-    six
-    urllib3
-  ];
-
-  # The tests do network requests, so disabled
-  doCheck = false;
-
-  pythonImportsCheck = [ "advocate" ];
-
-  meta = {
-    homepage = "https://github.com/JordanMilne/Advocate";
-    description = "SSRF-preventing wrapper around Python's requests library";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ pborzenkov ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f0816d0bb495..46fca33385ef 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -77,6 +77,7 @@ mapAliases {
   # keep-sorted start case=no numeric=yes
   abjad = throw "'abjad' was removed due to lack of maintenance"; # Added 2026-03-24
   abodepy = throw "'abodepy' has been renamed to/replaced by 'jaraco-abode'"; # Converted to throw 2025-10-29
+  advocate = throw "'advocate' has been removed due to being archived upstream and unused"; # added 2026-07-01
   aioinflux = throw "'aioinflux' was removed because it is abandonned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiosenz = throw "aiosenz was removed because Home Assistant switched to pysenz"; # added 2025-12-29
   aioshutil = throw "'aioshutil' was removed because uiprotect no longer depends on it"; # added 2026-02-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81b1bd4dac5a..8ec188cc9594 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -106,8 +106,6 @@ self: super: with self; {
 
   advantage-air = callPackage ../development/python-modules/advantage-air { };
 
-  advocate = callPackage ../development/python-modules/advocate { };
-
   aeidon = callPackage ../development/python-modules/aeidon { };
 
   aemet-opendata = callPackage ../development/python-modules/aemet-opendata { };
