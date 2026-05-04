From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlvwm: fix build with gcc15
Date: Mon, 04 May 2026 21:41:33 +0000
Message-ID: <516649.patch.a218085aa04e@nixpkgs.nixlore.dev>
In-Reply-To: <516649@nixpkgs.nixlore.dev>
References: <516649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516649/commits/a218085aa04e68a4834d67a45517c7918d782299
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlvwm/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ml/mlvwm/package.nix b/pkgs/by-name/ml/mlvwm/package.nix
index 1705496ec0c2..9c6fd1a00fed 100644
--- a/pkgs/by-name/ml/mlvwm/package.nix
+++ b/pkgs/by-name/ml/mlvwm/package.nix
@@ -21,6 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-ElKmi+ANuB3LPwZTMcr5HEMESjDwENbYnNIGdRP24d0=";
   };
 
+  postPatch = ''
+    # gcc15
+    substituteInPlace mlvwm/functions.h \
+      --replace-fail "void (*action)();" "void (*action)(char *);"
+  '';
+
   nativeBuildInputs = [ installShellFiles ];
 
   buildInputs = [
