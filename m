From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.qcs-sdk-python: disable on Python >= 3.13
Date: Thu, 12 Feb 2026 03:35:54 +0000
Message-ID: <489639.patch.754bffa5be6f@nixpkgs.nixlore.dev>
In-Reply-To: <489639@nixpkgs.nixlore.dev>
References: <489639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489639/commits/754bffa5be6faa28110295f26db3e6cc39e617e4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build with

    error: the configured Python interpreter version (3.13) is newer than PyO3's maximum supported version (3.12)
---
 pkgs/development/python-modules/qcs-sdk-python/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/qcs-sdk-python/default.nix b/pkgs/development/python-modules/qcs-sdk-python/default.nix
index a87642a979e1..05b0aa611699 100644
--- a/pkgs/development/python-modules/qcs-sdk-python/default.nix
+++ b/pkgs/development/python-modules/qcs-sdk-python/default.nix
@@ -7,6 +7,7 @@
   opentelemetry-sdk,
   pytest-asyncio,
   pytestCheckHook,
+  pythonAtLeast,
   qcs-api-client-common,
   quil,
   rustPlatform,
@@ -18,6 +19,9 @@ buildPythonPackage rec {
   version = "0.21.22";
   pyproject = true;
 
+  # error: the configured Python interpreter version (3.13) is newer than PyO3's maximum supported version (3.12)
+  disabled = pythonAtLeast "3.13";
+
   src = fetchFromGitHub {
     owner = "rigetti";
     repo = "qcs-sdk-rust";
