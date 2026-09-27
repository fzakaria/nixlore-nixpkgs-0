From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fromager: temporarily serialize tests
Date: Sun, 27 Sep 2026 21:55:20 +0000
Message-ID: <567668.patch.3f512e6bffa0@nixpkgs.nixlore.dev>
In-Reply-To: <567668@nixpkgs.nixlore.dev>
References: <567668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567668/commits/3f512e6bffa090f39dfea12d03bb3b0ad8a5ca2f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fadb9c2f2c506c83d73bcc56aa76e9da20737bdd)
---
 pkgs/by-name/fr/fromager/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
index 0058f2ab34fb..fb34a8e89d5f 100644
--- a/pkgs/by-name/fr/fromager/package.nix
+++ b/pkgs/by-name/fr/fromager/package.nix
@@ -57,6 +57,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   # backoff retries: https://github.com/python-wheel-build/fromager/pull/1348
   env.FROMAGER_HTTP_RETRIES = 0;
 
+  # Tests share repository directories and race during setup:
+  # https://github.com/python-wheel-build/fromager/pull/1349
+  dontUsePytestXdist = true;
+
   pythonImportsCheck = [
     "fromager"
   ];
