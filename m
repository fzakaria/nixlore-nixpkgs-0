From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] uradvd: extract version with fetchgit's postCheckout
Date: Mon, 07 Dec 2026 02:00:15 +0000
Message-ID: <598551.patch.86be5bb39367@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551/commits/86be5bb393676d6bca005fbaa43b0ace80e0fdc9
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/uradvd/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
index 580099af782c..36a83e7aa4d3 100644
--- a/pkgs/by-name/ur/uradvd/package.nix
+++ b/pkgs/by-name/ur/uradvd/package.nix
@@ -17,14 +17,18 @@ stdenv.mkDerivation {
     repo = "uradvd";
     rev = "1e64364d323acb8c71285a6fb85d384334e7007d";
     deepClone = true;
-    hash = "sha256-+MDhBuCPJ/dcKw4/z4PnXXGoNomIz/0QI32XfLR6fK0=";
+    leaveDotGit = false;
+    hash = "sha256-/FgXd6CxOa/YAvRmGq/hVrTwYl6CSUAUmS1olaFgYn0=";
+    postCheckout = ''
+      make -C"$out" version | grep "Version: " | sed 's/Version: //p' | tee "$out"/VERSION
+    '';
   };
 
   strictDeps = true;
 
-  nativeBuildInputs = [
-    gitMinimal
-  ];
+  preConfigure = ''
+    appendToVar makeFlags "VERSION=$(<VERSION)"
+  '';
 
   installPhase = ''
     runHook preInstall
