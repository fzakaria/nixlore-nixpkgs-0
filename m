From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trackma: fix build with strict requires-dist parsing
Date: Mon, 09 Nov 2026 17:18:52 +0000
Message-ID: <585589.patch.bf3d9881e293@nixpkgs.nixlore.dev>
In-Reply-To: <585589@nixpkgs.nixlore.dev>
References: <585589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585589/commits/bf3d9881e293eb4b9d580b516e45da87dd5c883f
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/tr/trackma/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tr/trackma/package.nix b/pkgs/by-name/tr/trackma/package.nix
index 63f1a6211f8a..c12184b858c3 100644
--- a/pkgs/by-name/tr/trackma/package.nix
+++ b/pkgs/by-name/tr/trackma/package.nix
@@ -44,6 +44,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     fetchSubmodules = true; # for anime-relations submodule
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"^1.2.0 || ^2.0.0"' '">=1.2.0,<3.0.0"'
+  '';
+
   nativeBuildInputs = [
     copyDesktopItems
     python3.pkgs.poetry-core
