From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ssort: 0.16.0 -> 0.17.0
Date: Sun, 25 Oct 2026 09:15:30 +0000
Message-ID: <578702.patch.5b32db98bca4@nixpkgs.nixlore.dev>
In-Reply-To: <578702@nixpkgs.nixlore.dev>
References: <578702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578702/commits/5b32db98bca44f8e4cab633313ebd88e8f77ea01
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes the build: the version is read from src/ssort/_version.py,
which only upstream's release workflow generates, so the metadata said
0.0.1+dev and failed the metadata check. Generate it with upstream's
scripts/freeze_version.py.

Changelog: https://github.com/bwhmather/ssort/releases/tag/0.17.0

Assisted-by: claude-opus-5-5
---
 pkgs/development/python-modules/ssort/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ssort/default.nix b/pkgs/development/python-modules/ssort/default.nix
index 0372acbd0075..7258210ce97f 100644
--- a/pkgs/development/python-modules/ssort/default.nix
+++ b/pkgs/development/python-modules/ssort/default.nix
@@ -10,16 +10,21 @@
 
 buildPythonPackage rec {
   pname = "ssort";
-  version = "0.16.0";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bwhmather";
     repo = "ssort";
     tag = version;
-    hash = "sha256-QVodBJsYryVue0QXaZbjo1JtwuCBUiuZ+XU+I7jJCq8=";
+    hash = "sha256-g2zEm0W+yaHbeWsnVhEnfITOaPACd1kG9fGOrkppWXY=";
   };
 
+  # Upstream's release workflow generates src/ssort/_version.py, otherwise the version is 0.0.1+dev
+  postPatch = ''
+    python scripts/freeze_version.py ${version}
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ pathspec ];
