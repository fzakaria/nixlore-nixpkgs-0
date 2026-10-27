From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotdl: 4.5.2 -> 4.6.0
Date: Tue, 27 Oct 2026 00:20:29 +0000
Message-ID: <579456.patch.becaa528ae41@nixpkgs.nixlore.dev>
In-Reply-To: <579456@nixpkgs.nixlore.dev>
References: <579456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579456/commits/becaa528ae4147995263ddeb7cf51c8371b428c5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/spotDL/spotify-downloader/compare/v4.5.2...v4.6.0

Changelog: https://github.com/spotDL/spotify-downloader/releases/tag/v4.6.0
---
 pkgs/by-name/sp/spotdl/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spotdl/package.nix b/pkgs/by-name/sp/spotdl/package.nix
index 0db5ba5e0c86..706c6b1f433d 100644
--- a/pkgs/by-name/sp/spotdl/package.nix
+++ b/pkgs/by-name/sp/spotdl/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "spotdl";
-  version = "4.5.2";
+  version = "4.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spotDL";
     repo = "spotify-downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qztG9q7hwajyCTVg0iTrPrvL2UYrzAPw7Z+CFOTSi/U=";
+    hash = "sha256-6qFLvwnvOUaT7NE+lkiat39yjVLySr5hDiFgSWKLXho=";
   };
 
   build-system = with python3Packages; [ hatchling ];
@@ -52,7 +52,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3Packages; [
     pyfakefs
+    pytest-asyncio
     pytest-mock
+    pytest-recording
     pytest-subprocess
     pytestCheckHook
     vcrpy
