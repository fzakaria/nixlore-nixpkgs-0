From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.flax: ignore FutureWarning in tests (present since keras 3.13.0)
Date: Thu, 18 Dec 2025 20:09:35 +0000
Message-ID: <472153.patch.33ddeff83336@nixpkgs.nixlore.dev>
In-Reply-To: <472153@nixpkgs.nixlore.dev>
References: <472153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472153/commits/33ddeff83336d4a091ffe5ecf9cf4e4f0f300065
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flax/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index e96da46fe386..7ad8ea62a125 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -83,6 +83,11 @@ buildPythonPackage rec {
     tensorflow
   ];
 
+  pytestFlags = [
+    # FutureWarning: In the future `np.object` will be defined as the corresponding NumPy scalar.
+    "-Wignore::FutureWarning"
+  ];
+
   disabledTestPaths = [
     # Docs test, needs extra deps + we're not interested in it.
     "docs/_ext/codediff_test.py"
