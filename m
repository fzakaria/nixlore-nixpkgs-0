From: "Nikita Wootten" <me@nikita.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pricehist: 1.4.7 -> 1.4.14
Date: Sun, 09 Nov 2025 22:56:04 +0000
Message-ID: <460179.patch.cf06151dddbc@nixpkgs.nixlore.dev>
In-Reply-To: <460179@nixpkgs.nixlore.dev>
References: <460179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460179/commits/cf06151dddbc32a6803f063ff1390e9aab44d5bc
X-GitHub-Login: nikitawootten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pricehist/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
index 00ed59849993..401fb1f08e46 100644
--- a/pkgs/by-name/pr/pricehist/package.nix
+++ b/pkgs/by-name/pr/pricehist/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pricehist";
-  version = "1.4.7";
+  version = "1.4.14";
   format = "pyproject";
 
   src = fetchFromGitLab {
     owner = "chrisberkhout";
     repo = "pricehist";
     tag = version;
-    hash = "sha256-SBRJxNnA+nOxO6h97WZZHwhxoXeNtb5+rDayn4Hw6so=";
+    hash = "sha256-BnyoSYVjs2odnOzSpvgMF860PDkz7tPNnM0s3Fep5G0=";
   };
 
   dependencies = with python3Packages; [
@@ -33,10 +33,16 @@ python3Packages.buildPythonApplication rec {
     pytestCheckHook
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'lxml = "^5.1.0"' 'lxml = "^6.0.0"'
+  '';
+
   meta = {
     description = "Command-line tool for fetching and formatting historical price data, with support for multiple data sources and output formats";
     homepage = "https://gitlab.com/chrisberkhout/pricehist";
     license = lib.licenses.mit;
     mainProgram = "pricehist";
+    maintainers = with lib.maintainers; [ nikitawootten ];
   };
 }
