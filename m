From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lparchive2epub: unpin ebooklib
Date: Mon, 27 Oct 2025 13:20:42 +0000
Message-ID: <456201.patch.fb6b69a5e7c6@nixpkgs.nixlore.dev>
In-Reply-To: <456201@nixpkgs.nixlore.dev>
References: <456201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456201/commits/fb6b69a5e7c6513c0b4664ef0a3824f7f4854a74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lparchive2epub/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/lp/lparchive2epub/package.nix b/pkgs/by-name/lp/lparchive2epub/package.nix
index b5f1058363ce..767c5cf2004d 100644
--- a/pkgs/by-name/lp/lparchive2epub/package.nix
+++ b/pkgs/by-name/lp/lparchive2epub/package.nix
@@ -19,6 +19,10 @@ python3Packages.buildPythonApplication rec {
 
   build-system = with python3Packages; [ poetry-core ];
 
+  pythonRelaxDeps = [
+    "ebooklib"
+  ];
+
   dependencies = with python3Packages; [
     ebooklib
     beautifulsoup4
