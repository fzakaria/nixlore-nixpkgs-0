From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/40] python3Packages.quantulum3: fetch from tag, minor modernization
Date: Thu, 17 Sep 2026 21:42:40 +0000
Message-ID: <564353.patch.e7d9e0c47c29@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/e7d9e0c47c29333ce14aa6327914719f40a39738
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quantulum3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/quantulum3/default.nix b/pkgs/development/python-modules/quantulum3/default.nix
index 912aaa82c3d4..c33df965ed7d 100644
--- a/pkgs/development/python-modules/quantulum3/default.nix
+++ b/pkgs/development/python-modules/quantulum3/default.nix
@@ -20,16 +20,16 @@ in
 buildPythonPackage {
   inherit version pname;
   pyproject = true;
+  __structuredAttrs = true;
 
-  # Pypi source package doesn't contain tests
   src = fetchFromGitHub {
     owner = "nielstron";
     repo = "quantulum3";
-    rev = "9dafd76d3586aa5ea1b96164d86c73037e827294";
-    hash = "sha256-fHztPeTbMp1aYsj+STYWzHgwdY0Q9078qXpXxtA8pPs=";
+    tag = version;
+    hash = "sha256-gE5JNUkIa+x/ottgXEf1WlieUG9mEcKjl3GSC2fWATY=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     inflect
     num2words
     numpy
