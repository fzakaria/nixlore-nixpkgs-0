From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] projectlibre: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:50:50 +0000
Message-ID: <600716.patch.5f66c064769a@nixpkgs.nixlore.dev>
In-Reply-To: <600716@nixpkgs.nixlore.dev>
References: <600716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600716/commits/5f66c064769a4c12ae73961279a642e9808453fa
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projectlibre/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pr/projectlibre/package.nix b/pkgs/by-name/pr/projectlibre/package.nix
index 607e27248e85..4ef382aaaaff 100644
--- a/pkgs/by-name/pr/projectlibre/package.nix
+++ b/pkgs/by-name/pr/projectlibre/package.nix
@@ -8,6 +8,7 @@
   makeWrapper,
   stripJavaArchivesHook,
 
+  bashNonInteractive,
   coreutils,
   jre,
   which,
@@ -23,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-eGoPtHy1XfPLnJXNDOMcek4spNKkNyZdby0IsZFZfME=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     ant
     jdk
@@ -30,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     stripJavaArchivesHook
   ];
 
+  # Shebang of projectlibre
+  buildInputs = [ bashNonInteractive ];
+
   runtimeDeps = [
     jre
     coreutils
