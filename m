From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trezor: relax click dependency
Date: Fri, 02 Jan 2026 08:50:10 +0000
Message-ID: <476172.patch.8ce5edb6e53b@nixpkgs.nixlore.dev>
In-Reply-To: <476172@nixpkgs.nixlore.dev>
References: <476172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476172/commits/8ce5edb6e53b493dcb80f2d55658d43b51f42df7
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trezor/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
index 55052cd320f5..daaf959139f8 100644
--- a/pkgs/development/python-modules/trezor/default.nix
+++ b/pkgs/development/python-modules/trezor/default.nix
@@ -46,6 +46,9 @@ buildPythonPackage rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ trezor-udev-rules ];
 
+  # fix "click<8.2,>=7 not satisfied by version 8.3.1"
+  pythonRelaxDeps = [ "click" ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTestPaths = [
