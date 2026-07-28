From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lib4vex: fix version in code
Date: Tue, 28 Jul 2026 12:07:04 +0000
Message-ID: <546649.patch.38c83a495d82@nixpkgs.nixlore.dev>
In-Reply-To: <546649@nixpkgs.nixlore.dev>
References: <546649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546649/commits/38c83a495d829bbacd88fb4314954a38cab10360
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lib4vex/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/lib4vex/default.nix b/pkgs/development/python-modules/lib4vex/default.nix
index c46caeac38be..9406be0270e9 100644
--- a/pkgs/development/python-modules/lib4vex/default.nix
+++ b/pkgs/development/python-modules/lib4vex/default.nix
@@ -20,6 +20,12 @@ buildPythonPackage rec {
     hash = "sha256-XH3Y2kbsJFR202F8bmcd3IWpgHS36W+ylDObtBFNFFg=";
   };
 
+  # https://github.com/anthonyharrison/lib4vex/pull/7
+  postPatch = ''
+    substituteInPlace lib4vex/version.py \
+      --replace-fail '"0.2.2"' '"0.2.3"'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
