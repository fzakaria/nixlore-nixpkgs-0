From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.symbex: disable tests broken due to click 8.2.0
Date: Tue, 21 Oct 2025 20:11:30 +0000
Message-ID: <454329.patch.3c25c6c08bec@nixpkgs.nixlore.dev>
In-Reply-To: <454329@nixpkgs.nixlore.dev>
References: <454329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454329/commits/3c25c6c08bec800eab39577d931c89817ddf4b73
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/symbex/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/symbex/default.nix b/pkgs/development/python-modules/symbex/default.nix
index 47405f4b8223..94cb8baf6d0b 100644
--- a/pkgs/development/python-modules/symbex/default.nix
+++ b/pkgs/development/python-modules/symbex/default.nix
@@ -35,6 +35,15 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
+  disabledTests = [
+    # Broken due to click 8.2.0 update
+    # https://github.com/simonw/symbex/issues/48
+    "test_output"
+    "test_replace"
+    "test_replace_errors"
+    "test_errors"
+  ];
+
   meta = {
     description = "Find the Python code for specified symbols";
     homepage = "https://github.com/simonw/symbex";
