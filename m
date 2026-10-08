From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] whisper-ctranslate2: ignore pyav<19 constraint
Date: Thu, 08 Oct 2026 05:40:33 +0000
Message-ID: <571616.patch.0e2d51141cab@nixpkgs.nixlore.dev>
In-Reply-To: <571616@nixpkgs.nixlore.dev>
References: <571616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571616/commits/0e2d51141cabe37522897fe8f2bfbc98d42d7b80
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisper-ctranslate2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wh/whisper-ctranslate2/package.nix b/pkgs/by-name/wh/whisper-ctranslate2/package.nix
index b0576a93a8ee..50d1afea9d06 100644
--- a/pkgs/by-name/wh/whisper-ctranslate2/package.nix
+++ b/pkgs/by-name/wh/whisper-ctranslate2/package.nix
@@ -30,6 +30,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tqdm
   ];
 
+  pythonRelaxDeps = [ "av" ];
+
   nativeCheckInputs = with python3Packages; [
     nose2
   ];
