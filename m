From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencamlib / freecad
Date: Tue, 21 Jul 2026 15:07:06 +0000
Message-ID: <544246.c5035687927@nixpkgs.nixlore.dev>
In-Reply-To: <544246@nixpkgs.nixlore.dev>
References: <544246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544246#issuecomment-5035687927
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch may be sufficient to fix this:
```diff
diff --git a/pkgs/development/python-modules/opencamlib/default.nix b/pkgs/development/python-modules/opencamlib/default.nix
index 101482b80711..8496d2d0d855 100644
--- a/pkgs/development/python-modules/opencamlib/default.nix
+++ b/pkgs/development/python-modules/opencamlib/default.nix
@@ -39,7 +39,8 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'version = "2022.12.18"' 'version = "${version}"'
+      --replace-fail 'version = "2022.12.18"' 'version = "${version}"' \
+      --replace-fail 'cmake.verbose' 'build.verbose'
   '';
 
   dontUseCmakeConfigure = true;
```
