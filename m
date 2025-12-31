From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beartype: disable on python>=3.14
Date: Wed, 31 Dec 2025 14:22:01 +0000
Message-ID: <475614.patch.f60809f9c1d5@nixpkgs.nixlore.dev>
In-Reply-To: <475614@nixpkgs.nixlore.dev>
References: <475614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475614/commits/f60809f9c1d5e04e92fabafde39a72955d4d7342
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beartype/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/beartype/default.nix b/pkgs/development/python-modules/beartype/default.nix
index 1458225ed605..a8a1149930d6 100644
--- a/pkgs/development/python-modules/beartype/default.nix
+++ b/pkgs/development/python-modules/beartype/default.nix
@@ -20,6 +20,14 @@ buildPythonPackage rec {
     hash = "sha256-oD7LS+c+mZ8W4YnAaAYxQkbUlmO8E2TPxy0PBI7Jr7A=";
   };
 
+  # Several tests fail with:
+  # - beartype.roar.BeartypeDecorHintNonpepException
+  # - RuntimeError: There is no current event loop in thread 'MainThread'
+  # - Failed: DID NOT RAISE <class 'beartype.roar.BeartypeDecorHintNonpepException'>
+  # - AssertionError
+  # - ...
+  disabled = pythonAtLeast "3.14";
+
   build-system = [ hatchling ];
 
   nativeCheckInputs = [
