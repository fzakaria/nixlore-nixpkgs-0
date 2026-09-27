From: =?utf-8?q?Linnea_Gr=C3=A4f?= <nea@nea.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httpstat: fix version detection in setup.py
Date: Sun, 27 Sep 2026 17:58:03 +0000
Message-ID: <567576.patch.386fb1a5c853@nixpkgs.nixlore.dev>
In-Reply-To: <567576@nixpkgs.nixlore.dev>
References: <567576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567576/commits/386fb1a5c85324b17bcfc483865e3c70a40d7964
X-GitHub-Login: lineargraph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httpstat/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ht/httpstat/package.nix b/pkgs/by-name/ht/httpstat/package.nix
index fc9382a891fe..e8790b593fea 100644
--- a/pkgs/by-name/ht/httpstat/package.nix
+++ b/pkgs/by-name/ht/httpstat/package.nix
@@ -17,9 +17,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     sha256 = "sha256-dOHFLw8suvpuZkcKEzq5HktMYBGE7+vtTD609TkAFfw=";
   };
 
+  # python3.8+ changed AST parsing, so until upstream builds against newer versions this has to do
+  postPatch = ''
+    substituteInPlace setup.py --replace-fail \
+      "version=get_version()" \
+      "version='${finalAttrs.version}'"
+  '';
+
   build-system = with python3Packages; [ setuptools ];
 
-  doCheck = false; # No tests
   buildInputs = [ glibcLocales ];
   runtimeDeps = [ curl ];
 
