From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fromager: temporarily serialize tests
Date: Sun, 27 Sep 2026 19:34:14 +0000
Message-ID: <567607.patch.fadb9c2f2c50@nixpkgs.nixlore.dev>
In-Reply-To: <567607@nixpkgs.nixlore.dev>
References: <567607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567607/commits/fadb9c2f2c506c83d73bcc56aa76e9da20737bdd
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fromager/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
index 914b2d968520..2d3077cca4cf 100644
--- a/pkgs/by-name/fr/fromager/package.nix
+++ b/pkgs/by-name/fr/fromager/package.nix
@@ -59,6 +59,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # backoff retries: https://github.com/python-wheel-build/fromager/pull/1348
   env.FROMAGER_HTTP_RETRIES = 0;
 
+  # Tests share repository directories and race during setup:
+  # https://github.com/python-wheel-build/fromager/pull/1349
+  dontUsePytestXdist = true;
+  pytestFlags = [ "--numprocesses=0" ];
+
   pythonImportsCheck = [
     "fromager"
   ];
