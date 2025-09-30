From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memray: 1.18.0 -> 1.19.0
Date: Tue, 30 Sep 2025 16:24:15 +0000
Message-ID: <447521.patch.407d5affde51@nixpkgs.nixlore.dev>
In-Reply-To: <447521@nixpkgs.nixlore.dev>
References: <447521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447521/commits/407d5affde518a0aa682d209992a359c054d09be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bloomberg/memray/releases/tag/v1.19.0
---
 pkgs/by-name/me/memray/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/me/memray/package.nix b/pkgs/by-name/me/memray/package.nix
index bae7b8412c1c..28bcc83c412d 100644
--- a/pkgs/by-name/me/memray/package.nix
+++ b/pkgs/by-name/me/memray/package.nix
@@ -10,24 +10,16 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "memray";
-  version = "1.18.0";
+  version = "1.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bloomberg";
     repo = "memray";
     tag = "v${version}";
-    hash = "sha256-bShFMuDJlvBA3rQJRwXlsgRk4q+gdFQjOpDzOrp4/8k=";
+    hash = "sha256-yOiN4KES+zCHp/n0pN73Yv6ibEtUGy1pqiH/3WECqkA=";
   };
 
-  # AttributeError: 'Label' object has no attribute 'renderable'.
-  # In textual==0.6.0, the `renderable` property was renamed to `content`
-  # https://github.com/Textualize/textual/pull/6041
-  postPatch = ''
-    substituteInPlace tests/unit/test_tui_reporter.py \
-      --replace-fail ".renderable" ".content"
-  '';
-
   build-system = with python3Packages; [
     distutils
     setuptools
