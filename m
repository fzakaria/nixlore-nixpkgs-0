From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-shared-session-scope: 0.5.0 -> 0.5.1
Date: Thu, 28 Aug 2025 01:30:20 +0000
Message-ID: <437742.patch.e9a76a7bfa19@nixpkgs.nixlore.dev>
In-Reply-To: <437742@nixpkgs.nixlore.dev>
References: <437742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437742/commits/e9a76a7bfa1986b797f306df6e53416e12007770
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to work with pytest-xdist >= 3.7.0.
changelog: https://github.com/StefanBRas/pytest-shared-session-scope/releases/tag/v0.5.1
---
 .../pytest-shared-session-scope/default.nix            | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-shared-session-scope/default.nix b/pkgs/development/python-modules/pytest-shared-session-scope/default.nix
index eca884496868..0098b51330ba 100644
--- a/pkgs/development/python-modules/pytest-shared-session-scope/default.nix
+++ b/pkgs/development/python-modules/pytest-shared-session-scope/default.nix
@@ -13,22 +13,16 @@
 
 buildPythonPackage rec {
   pname = "pytest-shared-session-scope";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "StefanBRas";
     repo = "pytest-shared-session-scope";
     tag = "v${version}";
-    hash = "sha256-/26iwaV6E15TWrObIvXE4AipEboe1gv6WYu4BndPtUs=";
+    hash = "sha256-HB8RuF/+BmW3KBZ7C8EpUMuBntvcjSsrkLUiBvPwcf8=";
   };
 
-  postPatch = ''
-    # https://github.com/StefanBRas/pytest-shared-session-scope/issues/39
-    substituteInPlace src/pytest_shared_session_scope/_scheduler.py \
-      --replace-fail parse_spec_config parse_tx_spec_config
-  '';
-
   build-system = [ hatchling ];
 
   dependencies = [
