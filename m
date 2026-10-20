From: "wenjin" <hewenjin94@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jdt-language-server: pinned jdk version to 25
Date: Tue, 20 Oct 2026 13:40:32 +0000
Message-ID: <576409.patch.21583dceac21@nixpkgs.nixlore.dev>
In-Reply-To: <576409@nixpkgs.nixlore.dev>
References: <576409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576409/commits/21583dceac21814260199a3aea15e1ab18617653
X-GitHub-Login: wenjinnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.62.0, jdt-language-server eclipse bundled packages required jdk
25

Assisted-by: Pi (openai-codex, gpt-6-luna)
---
 pkgs/by-name/jd/jdt-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jd/jdt-language-server/package.nix b/pkgs/by-name/jd/jdt-language-server/package.nix
index 8c1938c43926..00807cb96646 100644
--- a/pkgs/by-name/jd/jdt-language-server/package.nix
+++ b/pkgs/by-name/jd/jdt-language-server/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   python3,
-  jdk,
+  jdk25,
 }:
 
 let
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     # in the wrapper, instead of searching for it in PATH at runtime.
     substituteInPlace bin/jdtls.py \
       --replace-fail "jdtls_base_path = Path(__file__).parent.parent" "jdtls_base_path = Path(\"$out/share/java/jdtls/\")" \
-      --replace-fail "java_executable = get_java_executable(known_args)" "java_executable = '${lib.getExe jdk}'"
+      --replace-fail "java_executable = get_java_executable(known_args)" "java_executable = '${lib.getExe jdk25}'"
   '';
 
   installPhase =
