From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ns-3: fix build failure
Date: Thu, 12 Nov 2026 11:13:07 +0000
Message-ID: <587136.patch.038b959c519a@nixpkgs.nixlore.dev>
In-Reply-To: <587136@nixpkgs.nixlore.dev>
References: <587136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587136/commits/038b959c519a4e21baa90006fef9c7337f24d6da
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/ns-3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ns/ns-3/package.nix b/pkgs/by-name/ns/ns-3/package.nix
index 268a692197a9..5408376a0d27 100644
--- a/pkgs/by-name/ns/ns-3/package.nix
+++ b/pkgs/by-name/ns/ns-3/package.nix
@@ -142,6 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DPython3_LIBRARY_DIRS=${pythonEnv}/lib"
     "-DPython3_INCLUDE_DIRS=${pythonEnv}/include"
     "-DPython3_EXECUTABLE=${pythonEnv}/bin/python"
+    "-DNS3_WARNINGS_AS_ERRORS=OFF"
     "-DNS3_PYTHON_BINDINGS=ON"
     "-DNS3_DES_METRICS=ON"
     "-DNS3_BINDINGS_INSTALL_DIR=${pythonEnv.sitePackages}"
