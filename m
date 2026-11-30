From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-markdown: 0.2.7 -> 0.3.1
Date: Mon, 30 Nov 2026 03:58:13 +0000
Message-ID: <595360.patch.8397d4fff023@nixpkgs.nixlore.dev>
In-Reply-To: <595360@nixpkgs.nixlore.dev>
References: <595360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595360/commits/8397d4fff02363f0718ef04a7db9a8c0f2fd1d28
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../video/obs-studio/plugins/obs-markdown.nix        | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix b/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix
index dbe70c33b97e..d15ff976f8ff 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix
@@ -4,26 +4,32 @@
   fetchFromGitHub,
   cmake,
   obs-studio,
+  qt6,
 }:
 
 stdenv.mkDerivation rec {
   pname = "obs-markdown";
-  version = "0.2.7";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "exeldro";
     repo = "obs-markdown";
     rev = version;
-    hash = "sha256-5ajX/cEa0n12Putx1k3ctl1v9wRzJRhyJNDlmjSMbeU=";
+    hash = "sha256-AUDpwFRYRvL2As0cczUiQIjPeTi9yPczjh9AEkSFd2o=";
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+  ];
 
   postInstall = ''
     rm -rf $out/obs-plugins $out/data
   '';
 
+  dontWrapQtApps = true;
+
   meta = {
     description = "Plugin for OBS Studio to add Markdown sources";
     homepage = "https://github.com/exeldro/obs-markdown";
