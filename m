From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] beetsPackages.filetote: put build-system nearer src
Date: Thu, 16 Oct 2025 10:15:18 +0000
Message-ID: <452540.patch.a1fc43f7efb7@nixpkgs.nixlore.dev>
In-Reply-To: <452540@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540/commits/a1fc43f7efb744f48006eb829e7e74abee5df8cd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/plugins/filetote.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/filetote.nix b/pkgs/tools/audio/beets/plugins/filetote.nix
index 62af7d48b2a4..9f2c49375639 100644
--- a/pkgs/tools/audio/beets/plugins/filetote.nix
+++ b/pkgs/tools/audio/beets/plugins/filetote.nix
@@ -23,12 +23,14 @@ python3Packages.buildPythonApplication rec {
     substituteInPlace pyproject.toml --replace-fail "poetry-core<2.0.0" "poetry-core"
   '';
 
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
   nativeBuildInputs = [
     beets
   ];
 
-  build-system = [ python3Packages.poetry-core ];
-
   dependencies = with python3Packages; [
     mediafile
     reflink
