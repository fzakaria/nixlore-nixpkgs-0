From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdist: migration to pyproject
Date: Tue, 12 May 2026 22:58:47 +0000
Message-ID: <519575.patch.3a0837644440@nixpkgs.nixlore.dev>
In-Reply-To: <519575@nixpkgs.nixlore.dev>
References: <519575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519575/commits/3a08376444407e4bef0b119606119d8a3379b3e5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdist/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cd/cdist/package.nix b/pkgs/by-name/cd/cdist/package.nix
index b466d4cd01ac..b877f383572e 100644
--- a/pkgs/by-name/cd/cdist/package.nix
+++ b/pkgs/by-name/cd/cdist/package.nix
@@ -7,7 +7,8 @@
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cdist";
   version = "7.0.0";
-  format = "setuptools";
+  pyproject = true;
+
   outputs = [
     "out"
     "man"
@@ -22,6 +23,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-lIx0RtGQJdY2e00azI9yS6TV+5pCegpKOOD0dQmgMqA=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
   nativeBuildInputs = with python3Packages; [
     six
     sphinxHook
