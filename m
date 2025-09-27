From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.linearmodels: relax setuptools-scm
Date: Sat, 27 Sep 2025 15:25:51 +0000
Message-ID: <446677.patch.231c50bfc2ac@nixpkgs.nixlore.dev>
In-Reply-To: <446677@nixpkgs.nixlore.dev>
References: <446677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446677/commits/231c50bfc2acf09926a9923bc3868ae619ca74a6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linearmodels/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/linearmodels/default.nix b/pkgs/development/python-modules/linearmodels/default.nix
index c8f3b819959d..70c9c6b611ad 100644
--- a/pkgs/development/python-modules/linearmodels/default.nix
+++ b/pkgs/development/python-modules/linearmodels/default.nix
@@ -27,6 +27,13 @@ buildPythonPackage rec {
     hash = "sha256-oWVBsFSKnv/8AHYP5sxO6+u5+hsOw/uQlOetse5ue88=";
   };
 
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace-fail "setuptools_scm[toml]>=8.0.0,<9.0.0" "setuptools_scm[toml]"
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools_scm[toml]>=8,<9" "setuptools_scm[toml]"
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
