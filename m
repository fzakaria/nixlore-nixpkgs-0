From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xviewer: 3.4.12 -> 3.4.13
Date: Sun, 23 Nov 2025 04:47:06 +0000
Message-ID: <464175.patch.0ffe9d75aa77@nixpkgs.nixlore.dev>
In-Reply-To: <464175@nixpkgs.nixlore.dev>
References: <464175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464175/commits/0ffe9d75aa7772d8dd1a8d71917473b3fb32ead9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/xviewer/compare/3.4.12...3.4.13
---
 pkgs/by-name/xv/xviewer/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xv/xviewer/package.nix b/pkgs/by-name/xv/xviewer/package.nix
index d4326ad4b1b0..347bfa33d3b7 100644
--- a/pkgs/by-name/xv/xviewer/package.nix
+++ b/pkgs/by-name/xv/xviewer/package.nix
@@ -24,17 +24,18 @@
   cinnamon-desktop,
   yelp-tools,
   xapp,
+  xapp-symbolic-icons,
 }:
 
 stdenv.mkDerivation rec {
   pname = "xviewer";
-  version = "3.4.12";
+  version = "3.4.13";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xviewer";
     rev = version;
-    hash = "sha256-WvA8T6r9DtlpOZLMEOILO6/0Am3bhCLM8FnwXvALjS8=";
+    hash = "sha256-g7ifQ+2FeZzpWfKgtFrWj0YDOB0++s6KGffHhvqGNQE=";
   };
 
   nativeBuildInputs = [
@@ -77,6 +78,12 @@ stdenv.mkDerivation rec {
       --replace-fail "g_irepository_require" "gi_repository_require"
   '';
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${lib.makeSearchPath "share" [ xapp-symbolic-icons ]}"
+    )
+  '';
+
   meta = with lib; {
     description = "Generic image viewer from Linux Mint";
     mainProgram = "xviewer";
