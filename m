From: "ciznia" <hosquetgabriel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.countryinfo: 1.0.1 -> 1.1.0
Date: Tue, 17 Nov 2026 14:22:05 +0000
Message-ID: <589533.patch.2025ddd3f94e@nixpkgs.nixlore.dev>
In-Reply-To: <589533@nixpkgs.nixlore.dev>
References: <589533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589533/commits/2025ddd3f94e0cc75fbf6a23354ab74708a8a74d
X-GitHub-Login: Ciznia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/countryinfo/default.nix            | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/countryinfo/default.nix b/pkgs/development/python-modules/countryinfo/default.nix
index 6fd60d242d3c..d2e5cf7f5afd 100644
--- a/pkgs/development/python-modules/countryinfo/default.nix
+++ b/pkgs/development/python-modules/countryinfo/default.nix
@@ -11,14 +11,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "countryinfo";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "porimol";
     repo = "countryinfo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PE9XiVH6XE+OSySL5Lo0MPWyIEX8xgeHQB7MttMfmz8=";
+    hash = "sha256-nd5KQdpQzRaPHwA2u8DCIWZEskODTkmG1r+piHvEEVo=";
+    # fix for case-insensitive filesystems
+    postFetch = ''
+      cd "$out/countryinfo/data"
+      cp curaçao.json "$TMPDIR/curacao.json"
+      rm -f Curaçao.json curaçao.json
+      cp "$TMPDIR/curacao.json" curaçao.json
+    '';
   };
 
   pythonRelaxDeps = [ "typer" ];
