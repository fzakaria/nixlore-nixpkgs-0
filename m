From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.svgdigitizer: unbreak on darwin
Date: Wed, 16 Jul 2025 20:50:43 +0000
Message-ID: <425911.patch.3c210865c912@nixpkgs.nixlore.dev>
In-Reply-To: <425911@nixpkgs.nixlore.dev>
References: <425911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425911/commits/3c210865c912d5e7dfe62e7f30ba10ae61375977
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svgdigitizer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/svgdigitizer/default.nix b/pkgs/development/python-modules/svgdigitizer/default.nix
index e66a37255080..025fb86893b7 100644
--- a/pkgs/development/python-modules/svgdigitizer/default.nix
+++ b/pkgs/development/python-modules/svgdigitizer/default.nix
@@ -59,6 +59,8 @@ buildPythonPackage rec {
     svgpathtools
     svgwrite
   ];
+  # https://github.com/echemdb/svgdigitizer/issues/252
+  MPLBACKEND = "Agg";
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -78,7 +80,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/echemdb/svgdigitizer/blob/${src.rev}/ChangeLog";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ doronbehar ];
-    # https://github.com/echemdb/svgdigitizer/issues/252
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
