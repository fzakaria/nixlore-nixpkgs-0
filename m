From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: fix DoS via out-of-bounds check bypass in API
Date: Tue, 20 Jan 2026 11:56:59 +0000
Message-ID: <481932.patch.6d8aad34a1af@nixpkgs.nixlore.dev>
In-Reply-To: <481932@nixpkgs.nixlore.dev>
References: <481932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481932/commits/6d8aad34a1af63d8e4aea02c0b358b5005cd1f4c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2026-23833
Closes: #481887
---
 pkgs/by-name/es/esphome/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 3ee54e8e168d..a4dcd1dff298 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -4,6 +4,7 @@
   callPackage,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch,
   installShellFiles,
   platformio,
   esptool,
@@ -49,6 +50,12 @@ python.pkgs.buildPythonApplication rec {
     # own python environment through `python -m esptool` and then fails to find
     # the esptool library.
     ./esp32-post-build-esptool-reference.patch
+
+    (fetchpatch {
+      name = "CVE-2026-23833.patch";
+      url = "https://github.com/esphome/esphome/commit/69d7b6e9210390051318bd8e6410727689de08d6.patch";
+      hash = "sha256-TuKsj5tSxV49U9f3OpJECe7UcpKYhkvwPclRtDkK3KU=";
+    })
   ];
 
   build-system = with python.pkgs; [
