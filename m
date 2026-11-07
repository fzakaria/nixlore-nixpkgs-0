From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] salut: fix build with newer rustc
Date: Sat, 07 Nov 2026 19:46:47 +0000
Message-ID: <584661.patch.c462fb5967ad@nixpkgs.nixlore.dev>
In-Reply-To: <584661@nixpkgs.nixlore.dev>
References: <584661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584661/commits/c462fb5967ad969f42acd5538d21ce2a4924ac7f
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/sa/salut/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sa/salut/package.nix b/pkgs/by-name/sa/salut/package.nix
index 1287fae14b08..46eb31d0a87a 100644
--- a/pkgs/by-name/sa/salut/package.nix
+++ b/pkgs/by-name/sa/salut/package.nix
@@ -21,6 +21,12 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-xqj9USqVG7g2zT2P3VxDVt8fFDtyUnZOdT6gYZh4cRI=";
 
+  postPatch = ''
+    substituteInPlace "$cargoDepsCopy"/source-git-*/snui-*/src/context.rs \
+      --replace-fail " RadialGradient::new(" " tiny_skia::RadialGradient::new(" \
+      --replace-fail " LinearGradient::new(" " tiny_skia::LinearGradient::new("
+  '';
+
   nativeBuildInputs = [
     pkg-config
   ];
