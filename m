From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] easylpac: 0.8.0.2 -> 0.8.0.3
Date: Sun, 26 Apr 2026 11:09:21 +0000
Message-ID: <513669.patch.560218b4271d@nixpkgs.nixlore.dev>
In-Reply-To: <513669@nixpkgs.nixlore.dev>
References: <513669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513669/commits/560218b4271d061e90f28e6231c2b752aaf97ef7
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The $PATH lookup logic got merged upstream, so we can just bump the
latest version and not patch.
---
 pkgs/by-name/ea/easylpac/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ea/easylpac/package.nix b/pkgs/by-name/ea/easylpac/package.nix
index b425ea736555..3157980dad45 100644
--- a/pkgs/by-name/ea/easylpac/package.nix
+++ b/pkgs/by-name/ea/easylpac/package.nix
@@ -20,23 +20,17 @@
 
 buildGoModule rec {
   pname = "easylpac";
-  version = "0.8.0.2";
+  version = "0.8.0.3";
 
   src = fetchFromGitHub {
     owner = "creamlike1024";
     repo = "EasyLPAC";
     tag = version;
-    hash = "sha256-GxcaMyEaPIGf+/wzmmycmFssTkP5Praj4GCYbxbJU28=";
+    hash = "sha256-q76p0BqrG8opuTClYKLfmM5hdziJIrZCwQmg2NkzW/E=";
   };
 
   vendorHash = "sha256-52I8hlnoHPhygwr0dxDP50X2A7Gsh0v/0SGQFH3FG/8=";
 
-  # also include $PATH lookup logic for `lpac` in the darwin case.
-  postPatch = ''
-    substituteInPlace config.go --replace-fail \
-      'case "linux":' 'case "linux", "darwin":'
-  '';
-
   nativeBuildInputs = [
     copyDesktopItems
     pkg-config
