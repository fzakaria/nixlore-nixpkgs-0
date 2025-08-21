From: "ktechmidas" <daniel@ktechmidas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] chore: suggested fixes
Date: Thu, 21 Aug 2025 07:44:36 +0000
Message-ID: <435503.patch.07efd88c3ed6@nixpkgs.nixlore.dev>
In-Reply-To: <435503@nixpkgs.nixlore.dev>
References: <435503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435503/commits/07efd88c3ed68f1f5534cbdbb170a23a555e16c7
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/dashcore/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/blockchains/dashcore/default.nix b/pkgs/applications/blockchains/dashcore/default.nix
index 2379abe81075..5f0f97c028c8 100644
--- a/pkgs/applications/blockchains/dashcore/default.nix
+++ b/pkgs/applications/blockchains/dashcore/default.nix
@@ -35,8 +35,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "dashpay";
     repo = "dash";
-    rev = "v${version}";
-    sha256 = "15chd802km38jv1g4pdbqvydynqc6iqig3d8bxfmazaxjbkcrfgb";
+    tag = "v${version}";
+    hash = "sha256-67nM5pJdfVVdX6iNF3E0DFvf/MarXfLClmjUKQBqkJU=";
   };
 
   nativeBuildInputs = [
@@ -118,8 +118,8 @@ stdenv.mkDerivation rec {
     rev-prefix = "v";
   };
 
-  meta = with lib; {
-    description = "Dash Core - Digital Cash cryptocurrency wallet and node";
+  meta = {
+    description = "Digital Cash cryptocurrency wallet and node";
     longDescription = ''
       Dash is an open source peer-to-peer cryptocurrency with a strong focus on the
       payments industry. Dash offers a form of money that is portable, inexpensive,
@@ -128,9 +128,9 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://www.dash.org/";
     changelog = "https://github.com/dashpay/dash/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ktechmidas ];
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ktechmidas ];
+    platforms = lib.platforms.unix;
     mainProgram = if withGui then "dash-qt" else "dashd";
   };
 }
