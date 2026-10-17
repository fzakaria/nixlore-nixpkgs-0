From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] or-tools: use python.libPrefix
Date: Sat, 17 Oct 2026 01:47:14 +0000
Message-ID: <575076.patch.8016ea4f6164@nixpkgs.nixlore.dev>
In-Reply-To: <575076@nixpkgs.nixlore.dev>
References: <575076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575076/commits/8016ea4f61641eeecfe4918b1550cb8bb6ce6601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/or-tools/pybind11-2.13.6.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
index e54359c34b95..f3055b61e184 100644
--- a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
+++ b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
@@ -24,7 +24,7 @@ let
     substitutions = {
       out = placeholder "out";
       pythonInterpreter = python.pythonOnBuildForHost.interpreter;
-      pythonIncludeDir = "${python}/include/python${python.pythonVersion}";
+      pythonIncludeDir = "${python}/include/${python.libPrefix}";
       pythonSitePackages = "${python}/${python.sitePackages}";
     };
     meta.license = lib.licenses.mit;
