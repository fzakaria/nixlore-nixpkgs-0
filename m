From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.arch: relax setuptools-scm
Date: Tue, 23 Sep 2025 19:10:26 +0000
Message-ID: <445619.patch.962e94090138@nixpkgs.nixlore.dev>
In-Reply-To: <445619@nixpkgs.nixlore.dev>
References: <445619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445619/commits/962e940901382e0e107f9a45dd74589862654c45
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arch/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/arch/default.nix b/pkgs/development/python-modules/arch/default.nix
index f3c14da682eb..d1554c0a58a3 100644
--- a/pkgs/development/python-modules/arch/default.nix
+++ b/pkgs/development/python-modules/arch/default.nix
@@ -27,7 +27,9 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.cfg \
-      --replace 'PytestRemovedIn8Warning' 'PytestRemovedIn9Warning'
+      --replace-fail 'PytestRemovedIn8Warning' 'PytestRemovedIn9Warning'
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools_scm[toml]>=8.0.3,<9",' '"setuptools_scm[toml]",'
   '';
 
   build-system = [
