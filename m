From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.scipy: relax meson-python
Date: Mon, 19 Oct 2026 14:31:15 +0000
Message-ID: <576019.patch.8f9e9b7cc404@nixpkgs.nixlore.dev>
In-Reply-To: <576019@nixpkgs.nixlore.dev>
References: <576019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576019/commits/8f9e9b7cc404336f5fa2f42c7b44267039de85fb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 71b2cf8d75ef..23b577be470f 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -67,6 +67,7 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"pybind11>=2.13.2,<3.1.0",' '"pybind11",' \
+      --replace-fail "meson-python>=0.15.0,<0.22.0" "meson-python>=0.15.0" \
       --replace-fail "Cython>=3.2.0,<3.3.0" "Cython>=3.2.0"
   ''
   + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
