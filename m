From: "d-brasher" <175485311+d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.scalib: make portable
Date: Sun, 14 Jun 2026 00:12:02 +0000
Message-ID: <531500.patch.729cecc23f71@nixpkgs.nixlore.dev>
In-Reply-To: <531500@nixpkgs.nixlore.dev>
References: <531500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531500/commits/729cecc23f71f720e9b657266df2becafcf0e778
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not build with `target-cpu=native`
---
 pkgs/development/python-modules/scalib/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/scalib/default.nix b/pkgs/development/python-modules/scalib/default.nix
index 924d1a4e8d18..b192e90198ae 100644
--- a/pkgs/development/python-modules/scalib/default.nix
+++ b/pkgs/development/python-modules/scalib/default.nix
@@ -29,6 +29,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-DVXb93W0TmOcyGyMN5GmIJNAdbLeeFnNm+3QfTw2j5s=";
   };
 
+  env = {
+    SCALIB_PORTABLE = "1";
+  };
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"setuptools-scm-git-archive",' ""
