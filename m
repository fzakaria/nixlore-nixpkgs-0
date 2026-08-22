From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] glabels-qt: Enable strictDeps and __structuredAttrs, move dependency to buildInputs
Date: Sat, 22 Aug 2026 10:58:54 +0000
Message-ID: <555360.patch.0c25d3f2d581@nixpkgs.nixlore.dev>
In-Reply-To: <555360@nixpkgs.nixlore.dev>
References: <555360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555360/commits/0c25d3f2d58113ba482f9b1ca6776114060b9fa5
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glabels-qt/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glabels-qt/package.nix b/pkgs/by-name/gl/glabels-qt/package.nix
index 71dca99b3ae4..e4e8ad759d7b 100644
--- a/pkgs/by-name/gl/glabels-qt/package.nix
+++ b/pkgs/by-name/gl/glabels-qt/package.nix
@@ -17,10 +17,16 @@ stdenv.mkDerivation {
     hash = "sha256-oi9WOzt3o+5QpfHeosCnbvDmLirE7jXaQUJ5ADd3LY4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    qt6.qttools
+  ];
+
   nativeBuildInputs = [
     cmake
     qt6.wrapQtAppsHook
-    qt6.qttools
   ];
 
   meta = {
