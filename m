From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fladder: use finalAttrs
Date: Fri, 27 Feb 2026 11:53:15 +0000
Message-ID: <494789.patch.139edf9d6a07@nixpkgs.nixlore.dev>
In-Reply-To: <494789@nixpkgs.nixlore.dev>
References: <494789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494789/commits/139edf9d6a070ecad976372c12b7906550de8b5f
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index cb2e34b40598..e987af6a1c47 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -22,14 +22,14 @@ let
   media_kit_hash = "sha256-oJQ9sRQI4HpAIzoS995yfnzvx5ZzIubVANzbmxTt6LE=";
 in
 
-flutter.buildFlutterApplication rec {
+flutter.buildFlutterApplication (finalAttrs: {
   pname = "fladder";
   version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "DonutWare";
     repo = "Fladder";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-lmtEgBxCmEYcckhSAXhMPDzNQBluTyW0yjkt6Rr9byA=";
   };
 
@@ -107,4 +107,4 @@ flutter.buildFlutterApplication rec {
     ];
     mainProgram = "Fladder";
   };
-}
+})
